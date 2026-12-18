-- Lookingfor: sign-up data (profiles, interests, stories) + selfie storage.
-- Every table has Row Level Security on: a signed-in person can only read and
-- change their own rows. Matching will read other people's profiles later
-- through server-side functions, not directly from the app.

-- pgvector, for AI meaning-matching on stories later.
create extension if not exists vector with schema extensions;

-- ---------------------------------------------------------------------------
-- Shared helper: keep updated_at fresh.
-- ---------------------------------------------------------------------------
create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- ---------------------------------------------------------------------------
-- profiles: one row per person (screens 2, 3, 5, 6 of sign-up).
-- ---------------------------------------------------------------------------
create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,

  -- 2. Basics
  full_name text check (char_length(full_name) between 1 and 80),
  birth_year smallint check (birth_year between 1900 and 2100),
  gender text check (gender in ('woman', 'man', 'non_binary', 'prefer_not_to_say')),
  languages text[] not null default '{}',
  photo_path text,  -- path inside the private "avatars" storage bucket

  -- 3. Where and when
  home_area text,
  work_area text,
  travel_km smallint check (travel_km in (2, 5, 10, 20)),
  free_slots text[] not null default '{}' check (
    free_slots <@ array['weekday_morning', 'weekday_evening', 'weekend_morning',
                        'weekend_afternoon', 'weekend_evening']
  ),

  -- 5. Open to
  open_to text[] not null default '{}' check (
    open_to <@ array['activity_partner', 'friends', 'groups', 'flatmate', 'help', 'tickets']
  ),

  -- 6. Comfort
  meet_with text check (meet_with in ('anyone', 'same_gender')),
  group_pref text check (group_pref in ('one_on_one', 'groups', 'either')),

  -- 7. Your story (optional extra)
  work_field text check (char_length(work_field) <= 80),

  -- Progress through sign-up: last completed screen (1-7), and when it finished.
  onboarding_step smallint not null default 1,
  onboarded_at timestamptz,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger profiles_set_updated_at
  before update on public.profiles
  for each row execute function public.set_updated_at();

alter table public.profiles enable row level security;

create policy "Read own profile" on public.profiles
  for select to authenticated using ((select auth.uid()) = id);
create policy "Create own profile" on public.profiles
  for insert to authenticated with check ((select auth.uid()) = id);
create policy "Update own profile" on public.profiles
  for update to authenticated
  using ((select auth.uid()) = id) with check ((select auth.uid()) = id);

-- Create an empty profile automatically when someone verifies their phone.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id) values (new.id) on conflict (id) do nothing;
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------------------------------------------------------------------------
-- interests: up to 10 activity chips per person (screen 4).
-- ---------------------------------------------------------------------------
create table public.interests (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.profiles (id) on delete cascade,
  activity text not null check (char_length(activity) between 1 and 40),
  level text check (level in ('beginner', 'casual', 'competitive')),
  created_at timestamptz not null default now(),
  unique (user_id, activity)
);

create index interests_activity_idx on public.interests (activity);

create or replace function public.limit_interests()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if (select count(*) from public.interests
      where user_id = new.user_id and activity <> new.activity) >= 10 then
    raise exception 'You can pick up to 10 interests';
  end if;
  return new;
end;
$$;

create trigger interests_limit
  before insert on public.interests
  for each row execute function public.limit_interests();

alter table public.interests enable row level security;

create policy "Read own interests" on public.interests
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "Add own interests" on public.interests
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Change own interests" on public.interests
  for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Remove own interests" on public.interests
  for delete to authenticated using ((select auth.uid()) = user_id);

-- ---------------------------------------------------------------------------
-- stories: "about me" + 3 short prompt answers (screen 7), with an AI
-- embedding filled in later by a server function (gte-small, 384 numbers).
-- ---------------------------------------------------------------------------
create table public.stories (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.profiles (id) on delete cascade,
  prompt_key text not null check (
    prompt_key in ('about', 'ask_me_about', 'new_to_blr', 'been_through')
  ),
  body text not null check (char_length(body) between 1 and 500),
  embedding extensions.vector(384),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, prompt_key)
);

create index stories_embedding_idx on public.stories
  using hnsw (embedding extensions.vector_cosine_ops);

create trigger stories_set_updated_at
  before update on public.stories
  for each row execute function public.set_updated_at();

-- When the text changes, the old embedding no longer fits it.
create or replace function public.clear_story_embedding()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.body is distinct from old.body then
    new.embedding = null;
  end if;
  return new;
end;
$$;

create trigger stories_clear_embedding
  before update on public.stories
  for each row execute function public.clear_story_embedding();

alter table public.stories enable row level security;

create policy "Read own stories" on public.stories
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "Add own stories" on public.stories
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Change own stories" on public.stories
  for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Remove own stories" on public.stories
  for delete to authenticated using ((select auth.uid()) = user_id);

-- ---------------------------------------------------------------------------
-- Storage: private "avatars" bucket for selfies, one folder per person.
-- ---------------------------------------------------------------------------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('avatars', 'avatars', false, 5242880, array['image/jpeg', 'image/png', 'image/heic', 'image/webp'])
on conflict (id) do nothing;

create policy "Read own selfie" on storage.objects
  for select to authenticated
  using (bucket_id = 'avatars' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "Upload own selfie" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'avatars' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "Replace own selfie" on storage.objects
  for update to authenticated
  using (bucket_id = 'avatars' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "Delete own selfie" on storage.objects
  for delete to authenticated
  using (bucket_id = 'avatars' and (storage.foldername(name))[1] = (select auth.uid())::text);
