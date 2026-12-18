-- Safe to run more than once.
-- Lookingfor: "Looking for" prompts with a timer, "I'm in" replies, and matching.
--
-- A prompt is open until its timer runs out (or its owner closes it). While it
-- is open, every signed-in person can see it in their feed and reply.
-- Matching reads other people's profiles only through the security-definer
-- functions below, which return just what a match card needs (first name,
-- age, area, distance, reasons): never phone numbers or full profiles.

-- ---------------------------------------------------------------------------
-- Areas with map coordinates, for distances.
-- ---------------------------------------------------------------------------
create table if not exists public.areas (
  name text primary key,
  lat double precision not null,
  lng double precision not null
);

insert into public.areas (name, lat, lng) values
  ('Banashankari', 12.9255, 77.5468), ('Bannerghatta Road', 12.8876, 77.5970),
  ('Basavanagudi', 12.9406, 77.5738), ('Bellandur', 12.9304, 77.6784),
  ('BTM Layout', 12.9166, 77.6101), ('Cooke Town', 13.0010, 77.6260),
  ('Domlur', 12.9610, 77.6387), ('Electronic City', 12.8452, 77.6602),
  ('Frazer Town', 12.9986, 77.6150), ('Hebbal', 13.0358, 77.5970),
  ('Hennur', 13.0358, 77.6430), ('HSR Layout', 12.9116, 77.6474),
  ('Indiranagar', 12.9784, 77.6408), ('Jayanagar', 12.9250, 77.5938),
  ('JP Nagar', 12.9063, 77.5857), ('Kalyan Nagar', 13.0280, 77.6400),
  ('Kanakapura Road', 12.8780, 77.5450), ('Koramangala', 12.9352, 77.6245),
  ('Malleshwaram', 13.0035, 77.5710), ('Marathahalli', 12.9591, 77.6974),
  ('MG Road', 12.9756, 77.6050), ('Rajajinagar', 12.9910, 77.5520),
  ('Richmond Town', 12.9620, 77.6000), ('RT Nagar', 13.0213, 77.5947),
  ('Sadashivanagar', 13.0068, 77.5813), ('Sarjapur Road', 12.9010, 77.6870),
  ('Shivajinagar', 12.9857, 77.6057), ('Ulsoor', 12.9817, 77.6200),
  ('Vijayanagar', 12.9719, 77.5300), ('Whitefield', 12.9698, 77.7500),
  ('Yelahanka', 13.1007, 77.5963), ('Yeshwanthpur', 13.0285, 77.5409)
on conflict (name) do nothing;

-- One area was renamed in the app's list.
update public.profiles set home_area = 'MG Road' where home_area = 'MG Road / CBD';
update public.profiles set work_area = 'MG Road' where work_area = 'MG Road / CBD';

alter table public.areas enable row level security;
drop policy if exists "Anyone signed in can read areas" on public.areas;
create policy "Anyone signed in can read areas" on public.areas
  for select to authenticated using (true);

-- Straight-line distance in km between two areas (null if either is unknown).
create or replace function public.area_km(a text, b text)
returns double precision
language sql
stable
set search_path = ''
as $$
  select 12742 * asin(sqrt(
           power(sin(radians(y.lat - x.lat) / 2), 2) +
           cos(radians(x.lat)) * cos(radians(y.lat)) * power(sin(radians(y.lng - x.lng) / 2), 2)))
  from public.areas x, public.areas y
  where x.name = a and y.name = b
$$;

-- Sample (made-up) profiles are marked so they can be removed in one go.
alter table public.profiles add column if not exists is_sample boolean not null default false;

-- ---------------------------------------------------------------------------
-- looking_for: the prompts people post.
-- ---------------------------------------------------------------------------
create table if not exists public.looking_for (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.profiles (id) on delete cascade,
  body text not null check (char_length(body) between 3 and 280),
  activity text check (char_length(activity) <= 40),
  category text not null default 'activity_partner' check (
    category in ('activity_partner', 'friends', 'groups', 'flatmate', 'help', 'tickets')
  ),
  area text references public.areas (name),
  when_slot text check (
    when_slot in ('weekday_morning', 'weekday_evening', 'weekend_morning',
                  'weekend_afternoon', 'weekend_evening')
  ),
  expires_at timestamptz not null,
  closed_at timestamptz,
  created_at timestamptz not null default now(),
  check (expires_at > created_at and expires_at <= created_at + interval '7 days')
);

create index if not exists looking_for_open_idx on public.looking_for (expires_at) where closed_at is null;
create index if not exists looking_for_user_idx on public.looking_for (user_id);

alter table public.looking_for enable row level security;

drop policy if exists "See own and open prompts" on public.looking_for;
create policy "See own and open prompts" on public.looking_for
  for select to authenticated
  using ((select auth.uid()) = user_id or (closed_at is null and expires_at > now()));
drop policy if exists "Post own prompts" on public.looking_for;
create policy "Post own prompts" on public.looking_for
  for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists "Change own prompts" on public.looking_for;
create policy "Change own prompts" on public.looking_for
  for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
drop policy if exists "Delete own prompts" on public.looking_for;
create policy "Delete own prompts" on public.looking_for
  for delete to authenticated using ((select auth.uid()) = user_id);

-- ---------------------------------------------------------------------------
-- looking_for_replies: "I'm in" replies, allowed only while the timer runs.
-- ---------------------------------------------------------------------------
create table if not exists public.looking_for_replies (
  id bigint generated always as identity primary key,
  post_id bigint not null references public.looking_for (id) on delete cascade,
  user_id uuid not null references public.profiles (id) on delete cascade,
  message text not null default 'I''m in!' check (char_length(message) between 1 and 200),
  created_at timestamptz not null default now(),
  unique (post_id, user_id)
);

alter table public.looking_for_replies enable row level security;

drop policy if exists "See own replies" on public.looking_for_replies;
create policy "See own replies" on public.looking_for_replies
  for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists "Reply to open prompts of others" on public.looking_for_replies;
create policy "Reply to open prompts of others" on public.looking_for_replies
  for insert to authenticated
  with check (
    (select auth.uid()) = user_id
    and exists (
      select 1 from public.looking_for p
      where p.id = post_id and p.user_id <> (select auth.uid())
        and p.closed_at is null and p.expires_at > now()
    )
  );
drop policy if exists "Take back own replies" on public.looking_for_replies;
create policy "Take back own replies" on public.looking_for_replies
  for delete to authenticated using ((select auth.uid()) = user_id);

-- ---------------------------------------------------------------------------
-- Profile photos: any signed-in person may view them (verified profiles).
-- ---------------------------------------------------------------------------
drop policy if exists "Read own selfie" on storage.objects;
drop policy if exists "Signed-in people can see selfies" on storage.objects;
create policy "Signed-in people can see selfies" on storage.objects
  for select to authenticated using (bucket_id = 'avatars');

-- ---------------------------------------------------------------------------
-- Matching. Hard filters first (open to this kind of prompt, comfort
-- settings, distance), then a score from shared activity, free time, story
-- words and closeness. Embeddings will replace the word match later.
-- ---------------------------------------------------------------------------
create or replace function public.match_looking_for(p_post_id bigint, p_limit int default 20)
returns table (
  user_id uuid,
  first_name text,
  age int,
  home_area text,
  distance_km numeric,
  photo_path text,
  score int,
  reasons text[]
)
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
  if v_post.id is null or v_post.user_id <> auth.uid() then
    raise exception 'Not your prompt';
  end if;
  select * into v_me from public.profiles where id = auth.uid();
  v_area := coalesce(v_post.area, v_me.home_area);

  -- Every meaningful word of the prompt, OR-ed together.
  select to_tsquery('english', string_agg(quote_literal(w), ' | '))
    into v_query
    from unnest(tsvector_to_array(to_tsvector('english', v_post.body))) as w;

  return query
  with cand as (
    select p.*,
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
      and p.onboarded_at is not null
      and v_post.category = any (p.open_to)
      and (v_me.meet_with is distinct from 'same_gender' or p.gender = v_me.gender)
      and (p.meet_with is distinct from 'same_gender' or p.gender = v_me.gender)
  ), scored as (
    select c.*,
           (case when c.shares_activity then 50 else 0 end
            + case when c.free_then then 15 else 0 end
            + least(25, (c.words * 250)::int)
            + greatest(0, 10 - c.d::int))::int as s
    from cand c
    where c.d <= greatest(coalesce(c.travel_km, 5), coalesce(v_me.travel_km, 5))
  )
  select sc.id,
         split_part(sc.full_name, ' ', 1),
         (extract(year from now())::int - sc.birth_year)::int,
         sc.home_area,
         sc.d,
         sc.photo_path,
         sc.s,
         array_remove(array[
           case when sc.shares_activity then 'Into the same activity' end,
           case when sc.free_then then 'Free then' end,
           case when sc.words > 0 then 'Their story mentions this' end,
           case when sc.d <= 3 then 'Close by' else sc.d || ' km away' end
         ], null)
  from scored sc
  where sc.shares_activity or sc.words > 0 or v_post.category <> 'activity_partner'
  order by sc.s desc, sc.d
  limit p_limit;
end;
$$;

-- Open prompts from other people that suit me, nearest and best-fitting first.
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
  replied boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  with me as (select * from public.profiles where id = auth.uid())
  select l.id, l.body, l.activity, l.category, coalesce(l.area, p.home_area), l.when_slot, l.expires_at,
         split_part(p.full_name, ' ', 1),
         (extract(year from now())::int - p.birth_year)::int,
         p.photo_path,
         round(coalesce(public.area_km(coalesce(l.area, p.home_area), me.home_area), 99)::numeric, 1),
         exists (select 1 from public.looking_for_replies r where r.post_id = l.id and r.user_id = me.id)
  from public.looking_for l
  join public.profiles p on p.id = l.user_id
  cross join me
  where l.user_id <> me.id
    and l.closed_at is null
    and l.expires_at > now()
    and (me.meet_with is distinct from 'same_gender' or p.gender = me.gender)
    and (p.meet_with is distinct from 'same_gender' or p.gender = me.gender)
  order by
    (exists (select 1 from public.interests i where i.user_id = me.id and i.activity = l.activity)) desc,
    coalesce(public.area_km(coalesce(l.area, p.home_area), me.home_area), 99),
    l.expires_at
  limit p_limit
$$;

-- Who replied to one of my prompts.
create or replace function public.looking_for_replies_for(p_post_id bigint)
returns table (
  user_id uuid,
  first_name text,
  age int,
  home_area text,
  photo_path text,
  message text,
  created_at timestamptz
)
language sql
stable
security definer
set search_path = ''
as $$
  select p.id, split_part(p.full_name, ' ', 1),
         (extract(year from now())::int - p.birth_year)::int,
         p.home_area, p.photo_path, r.message, r.created_at
  from public.looking_for_replies r
  join public.looking_for l on l.id = r.post_id
  join public.profiles p on p.id = r.user_id
  where r.post_id = p_post_id and l.user_id = auth.uid()
  order by r.created_at
$$;

revoke execute on function public.match_looking_for(bigint, int) from public, anon;
revoke execute on function public.looking_for_feed(int) from public, anon;
revoke execute on function public.looking_for_replies_for(bigint) from public, anon;
grant execute on function public.match_looking_for(bigint, int) to authenticated;
grant execute on function public.looking_for_feed(int) to authenticated;
grant execute on function public.looking_for_replies_for(bigint) to authenticated;

-- Tell the API about the new tables right away.
notify pgrst, 'reload schema';
