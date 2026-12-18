-- Safe to run more than once.
-- Matches are private: the person who posts a prompt never sees the list of
-- people it matched, only how many. A prompt shows up only for the people it
-- matches ("someone with your interest is looking for…"), and only they can
-- reply. The poster sees someone only after that person replies.

-- ---------------------------------------------------------------------------
-- Core matcher (internal). All candidates for a prompt, or just one person
-- when p_only is given. Not callable from the app.
-- ---------------------------------------------------------------------------
create or replace function public._looking_for_matches(p_post_id bigint, p_only uuid default null)
returns table (user_id uuid, score int, reasons text[])
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_post public.looking_for;
  v_me public.profiles;
  v_area text;
  v_query tsquery;
begin
  select * into v_post from public.looking_for where id = p_post_id;
  if v_post.id is null then return; end if;
  select * into v_me from public.profiles where id = v_post.user_id;
  v_area := coalesce(v_post.area, v_me.home_area);

  select to_tsquery('english', string_agg(quote_literal(w), ' | '))
    into v_query
    from unnest(tsvector_to_array(to_tsvector('english', v_post.body))) as w;

  return query
  with cand as (
    select p.id, p.travel_km,
           round(coalesce(public.area_km(v_area, p.home_area), 99)::numeric, 1) as d,
           exists (select 1 from public.interests i
                   where i.user_id = p.id and i.activity = v_post.activity) as shares_activity,
           (v_post.when_slot is not null and v_post.when_slot = any (p.free_slots)) as free_then,
           coalesce((
             select ts_rank(to_tsvector('english',
                      coalesce(string_agg(s.body, ' '), '') || ' ' || coalesce(p.work_field, '')), v_query)
             from public.stories s where s.user_id = p.id
           ), 0) as words
    from public.profiles p
    where p.id <> v_post.user_id
      and (p_only is null or p.id = p_only)
      and p.onboarded_at is not null
      and v_post.category = any (p.open_to)
      and (v_me.meet_with is distinct from 'same_gender' or p.gender = v_me.gender)
      and (p.meet_with is distinct from 'same_gender' or p.gender = v_me.gender)
  )
  select c.id,
         (case when c.shares_activity then 50 else 0 end
          + case when c.free_then then 15 else 0 end
          + least(25, (c.words * 250)::int)
          + greatest(0, 10 - c.d::int))::int,
         array_remove(array[
           case when c.shares_activity then 'Matches your interests' end,
           case when c.free_then then 'When you''re usually free' end,
           case when c.d <= 3 then 'Close to you' else c.d || ' km from you' end
         ], null)
  from cand c
  where c.d <= greatest(coalesce(c.travel_km, 5), coalesce(v_me.travel_km, 5))
    and (c.shares_activity or c.words > 0 or v_post.category <> 'activity_partner');
end;
$$;

revoke execute on function public._looking_for_matches(bigint, uuid) from public, anon, authenticated;

-- The old function returned the match list to the poster: remove it.
drop function if exists public.match_looking_for(bigint, int);

-- How many people a prompt of mine reaches (a number only, no names).
create or replace function public.looking_for_reach(p_post_id bigint)
returns int
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not exists (select 1 from public.looking_for where id = p_post_id and user_id = auth.uid()) then
    raise exception 'Not your prompt';
  end if;
  return (select count(*) from public._looking_for_matches(p_post_id));
end;
$$;

-- Is this open prompt meant for me? Used by the reply rule below.
create or replace function public.looking_for_is_for_me(p_post_id bigint)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.looking_for l
    where l.id = p_post_id and l.user_id <> auth.uid()
      and l.closed_at is null and l.expires_at > now()
  ) and exists (select 1 from public._looking_for_matches(p_post_id, auth.uid()))
$$;

-- ---------------------------------------------------------------------------
-- Prompts: only the owner reads them directly. Others see them only through
-- the feed, and only when they match.
-- ---------------------------------------------------------------------------
drop policy if exists "See own and open prompts" on public.looking_for;
drop policy if exists "See own prompts" on public.looking_for;
create policy "See own prompts" on public.looking_for
  for select to authenticated using ((select auth.uid()) = user_id);

drop policy if exists "Reply to open prompts of others" on public.looking_for_replies;
drop policy if exists "Reply to prompts meant for me" on public.looking_for_replies;
create policy "Reply to prompts meant for me" on public.looking_for_replies
  for insert to authenticated
  with check ((select auth.uid()) = user_id and public.looking_for_is_for_me(post_id));

-- My feed: open prompts from others that match me, best fit first.
drop function if exists public.looking_for_feed(int);
create or replace function public.looking_for_feed(p_limit int default 30)
returns table (
  post_id bigint,
  body text,
  activity text,
  category text,
  area text,
  when_slot text,
  expires_at timestamptz,
  first_name text,
  age int,
  photo_path text,
  distance_km numeric,
  reasons text[],
  replied boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  select l.id, l.body, l.activity, l.category, coalesce(l.area, p.home_area), l.when_slot, l.expires_at,
         split_part(p.full_name, ' ', 1),
         (extract(year from now())::int - p.birth_year)::int,
         p.photo_path,
         round(coalesce(public.area_km(coalesce(l.area, p.home_area), me.home_area), 99)::numeric, 1),
         m.reasons,
         exists (select 1 from public.looking_for_replies r where r.post_id = l.id and r.user_id = me.id)
  from public.looking_for l
  join public.profiles p on p.id = l.user_id
  cross join (select * from public.profiles where id = auth.uid()) me
  cross join lateral public._looking_for_matches(l.id, me.id) m
  where l.user_id <> me.id
    and l.closed_at is null
    and l.expires_at > now()
  order by m.score desc, l.expires_at
  limit p_limit
$$;

revoke execute on function public.looking_for_reach(bigint) from public, anon;
revoke execute on function public.looking_for_is_for_me(bigint) from public, anon;
revoke execute on function public.looking_for_feed(int) from public, anon;
grant execute on function public.looking_for_reach(bigint) to authenticated;
grant execute on function public.looking_for_is_for_me(bigint) to authenticated;
grant execute on function public.looking_for_feed(int) to authenticated;

notify pgrst, 'reload schema';
