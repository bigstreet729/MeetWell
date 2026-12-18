-- ~100 made-up Bengaluru profiles so matching has people to find.
-- Run AFTER both migrations, in the Supabase SQL Editor. Safe to run twice.
-- Remove them all later with:
--   delete from auth.users where id in (select id from public.profiles where is_sample);
-- They have fake phone numbers and cannot sign in.

begin;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000001', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000001', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000001') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Aditi Rao', birth_year = 2000, gender = 'woman',
  languages = array['Kannada','English','Hindi']::text[], home_area = 'HSR Layout', travel_km = 5,
  free_slots = array['weekday_evening','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Product designer at a fintech startup',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000001';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000001';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000001', 'badminton', 'beginner'),
  ('00000000-0000-4000-8000-000000000001', 'running', 'casual'),
  ('00000000-0000-4000-8000-000000000001', 'cafes', null),
  ('00000000-0000-4000-8000-000000000001', 'food', null),
  ('00000000-0000-4000-8000-000000000001', 'art', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000001', 'about', 'I play badminton three evenings a week at a court near 27th Main and I''m always short of a doubles partner. Weekends start with a run at Agara Lake and end at a new cafe.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000002', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000002', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000002') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Rahul Menon', birth_year = 1995, gender = 'man',
  languages = array['Malayalam','English','Tamil']::text[], home_area = 'Koramangala', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Backend engineer, IIT Madras alum',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000002';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000002';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000002', 'chess', null),
  ('00000000-0000-4000-8000-000000000002', 'board_games', null),
  ('00000000-0000-4000-8000-000000000002', 'quizzing', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000002', 'about', 'Rated around 1700 on Lichess and I miss over-the-board chess from my IIT hostel days. Happy to host a Friday night board-game table too.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000003', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000003', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000003') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Priya Iyer', birth_year = 1992, gender = 'woman',
  languages = array['Tamil','Kannada','English']::text[], home_area = 'Jayanagar', travel_km = 10,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Carnatic vocalist and music teacher',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000003';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000003';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000003', 'volunteering', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000003', 'about', 'I teach Carnatic vocal to kids in Jayanagar and volunteer at a government school on Saturdays. Looking for people who want to start learning, at any age.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000004', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000004', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000004') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Karthik Gowda', birth_year = 2003, gender = 'man',
  languages = array['Kannada','English']::text[], home_area = 'Banashankari', travel_km = 20,
  free_slots = array['weekday_evening','weekend_afternoon','weekend_evening']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Final-year student at RV College of Engineering',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000004';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000004';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000004', 'cricket', 'competitive'),
  ('00000000-0000-4000-8000-000000000004', 'football', 'beginner'),
  ('00000000-0000-4000-8000-000000000004', 'coworking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000004', 'about', 'Weekend tennis-ball cricket is my whole personality. Also grinding for GATE, so a study buddy who keeps me off Valorant would help.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000005', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000005', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000005') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Sneha Kulkarni', birth_year = 1997, gender = 'woman',
  languages = array['Marathi','Hindi','English']::text[], home_area = 'Whitefield', travel_km = 5,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Data analyst at an MNC',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000005';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000005';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000005', 'trekking', 'beginner'),
  ('00000000-0000-4000-8000-000000000005', 'photography', null),
  ('00000000-0000-4000-8000-000000000005', 'travel', null),
  ('00000000-0000-4000-8000-000000000005', 'yoga', 'competitive');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000005', 'about', 'Did Kudremukh and Kumara Parvatha last year, aiming for Tadiandamol next. I carry a camera on every trek and love a sunrise climb.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000006', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000006', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000006') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Imran Khan', birth_year = 1988, gender = 'man',
  languages = array['Urdu','Hindi','Kannada','English']::text[], home_area = 'Frazer Town', travel_km = 10,
  free_slots = array['weekday_morning','weekend_evening']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Runs his family''s bakery',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000006';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000006';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000006', 'baking', null),
  ('00000000-0000-4000-8000-000000000006', 'food', null),
  ('00000000-0000-4000-8000-000000000006', 'cooking', null),
  ('00000000-0000-4000-8000-000000000006', 'football', 'beginner');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000006', 'about', 'Third generation baker on Mosque Road. Father of two, coach for my son''s Sunday football team, and always up for a Ramadan food walk.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000007', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000007', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000007') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Meera Shetty', birth_year = 1981, gender = 'woman',
  languages = array['Tulu','Kannada','English']::text[], home_area = 'Malleshwaram', travel_km = 10,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Gynaecologist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000007';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000007';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000007', 'books', null),
  ('00000000-0000-4000-8000-000000000007', 'walking', null),
  ('00000000-0000-4000-8000-000000000007', 'gardening', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000007', 'about', 'I run a small book club that meets once a month in Malleshwaram. Morning walks in Sankey Tank keep me sane between hospital shifts.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000008', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000008', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000008') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Vikram Singh', birth_year = 1998, gender = 'man',
  languages = array['Hindi','English']::text[], home_area = 'Indiranagar', travel_km = 20,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','groups','tickets']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Sales manager at a SaaS company',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000008';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000008';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000008', 'gym', 'competitive'),
  ('00000000-0000-4000-8000-000000000008', 'football', 'beginner'),
  ('00000000-0000-4000-8000-000000000008', 'gigs', null),
  ('00000000-0000-4000-8000-000000000008', 'standup', null),
  ('00000000-0000-4000-8000-000000000008', 'food', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000008', 'about', 'Lift five days a week and play futsal on Thursdays. Have an extra ticket for most big gigs because friends keep bailing on me.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000009', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000009', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000009') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Ananya Das', birth_year = 2002, gender = 'woman',
  languages = array['Bengali','Hindi','English']::text[], home_area = 'BTM Layout', travel_km = 5,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','flatmate']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'UX researcher',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000009';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000009';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000009', 'movies', null),
  ('00000000-0000-4000-8000-000000000009', 'books', null),
  ('00000000-0000-4000-8000-000000000009', 'writing', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000009', 'about', 'Moved here three months ago and looking for a flatmate in BTM or HSR from next month. I write short fiction and never miss a theatre show at Ranga Shankara.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000010', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000010', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000010') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Rohan Fernandes', birth_year = 1993, gender = 'man',
  languages = array['Konkani','English','Hindi']::text[], home_area = 'Richmond Town', travel_km = 10,
  free_slots = array['weekday_morning']::text[], open_to = array['activity_partner','friends','tickets']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Sous chef at a continental restaurant',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000010';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000010';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000010', 'cooking', null),
  ('00000000-0000-4000-8000-000000000010', 'food', null),
  ('00000000-0000-4000-8000-000000000010', 'gigs', null),
  ('00000000-0000-4000-8000-000000000010', 'cycling', 'beginner');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000010', 'about', 'Off on Monday mornings, cooking or cycling the rest of the week. I play guitar and would love a jam group that meets once a week.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000011', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000011', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000011') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Divya Reddy', birth_year = 1999, gender = 'woman',
  languages = array['Telugu','English','Hindi']::text[], home_area = 'Marathahalli', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'QA engineer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000011';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000011';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000011', 'dance', null),
  ('00000000-0000-4000-8000-000000000011', 'gym', 'competitive');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000011', 'about', 'Salsa social every Wednesday in Koramangala, looking for regular dance partners. Also want a carpool to Outer Ring Road on weekdays.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000012', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000012', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000012') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Nikhil Sharma', birth_year = 1990, gender = 'man',
  languages = array['Hindi','English']::text[], home_area = 'Hebbal', travel_km = 20,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Commercial pilot',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000012';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000012';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000012', 'travel', null),
  ('00000000-0000-4000-8000-000000000012', 'running', 'beginner'),
  ('00000000-0000-4000-8000-000000000012', 'photography', null),
  ('00000000-0000-4000-8000-000000000012', 'swimming', 'casual');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000012', 'about', 'Irregular roster, so I train at odd hours. Swim at the Hebbal pool and run on weekends; I enjoy talking personal finance over coffee.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000013', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000013', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000013') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Lakshmi Narayan', birth_year = 1964, gender = 'woman',
  languages = array['Kannada','Tamil','English']::text[], home_area = 'Basavanagudi', travel_km = 5,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Retired bank manager',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000013';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000013';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000013', 'walking', null),
  ('00000000-0000-4000-8000-000000000013', 'gardening', null),
  ('00000000-0000-4000-8000-000000000013', 'books', null),
  ('00000000-0000-4000-8000-000000000013', 'volunteering', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000013', 'about', 'Retired after 34 years at Canara Bank. I tend a terrace garden, walk at Lalbagh every morning and teach Kannada to newcomers for free.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000014', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000014', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000014') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Siddharth Jain', birth_year = 1996, gender = 'man',
  languages = array['Hindi','Marwari','English']::text[], home_area = 'Koramangala', travel_km = 10,
  free_slots = array['weekday_morning','weekday_evening']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Startup founder, edtech',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000014';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000014';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000014', 'running', 'casual'),
  ('00000000-0000-4000-8000-000000000014', 'chess', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000014', 'about', 'Building an edtech company with eight people. I mentor first-time founders and play blitz chess to switch off.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000015', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000015', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000015') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Pooja Hegde', birth_year = 2001, gender = 'woman',
  languages = array['Kannada','Tulu','English']::text[], home_area = 'Rajajinagar', travel_km = 10,
  free_slots = array['weekday_evening','weekend_afternoon']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Pharmacist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000015';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000015';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000015', 'yoga', 'casual'),
  ('00000000-0000-4000-8000-000000000015', 'baking', null),
  ('00000000-0000-4000-8000-000000000015', 'books', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000015', 'about', 'I foster cats from a Rajajinagar shelter and bake for adoption drives. Morning yoga is non-negotiable.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000016', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000016', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000016') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Aditya Krishnan', birth_year = 2004, gender = 'man',
  languages = array['Tamil','English']::text[], home_area = 'Electronic City', travel_km = 20,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','groups','flatmate']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Software intern',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000016';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000016';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000016', 'football', 'competitive');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000016', 'about', 'Need a flatmate near Electronic City Phase 1 for my first job. Big anime fan, plays FIFA and weekend futsal.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000017', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000017', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000017') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Shreya Banerjee', birth_year = 1994, gender = 'woman',
  languages = array['Bengali','Hindi','English']::text[], home_area = 'Domlur', travel_km = 5,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Journalist covering urban issues',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000017';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000017';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000017', 'writing', null),
  ('00000000-0000-4000-8000-000000000017', 'books', null),
  ('00000000-0000-4000-8000-000000000017', 'cycling', 'casual'),
  ('00000000-0000-4000-8000-000000000017', 'photography', null),
  ('00000000-0000-4000-8000-000000000017', 'volunteering', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000017', 'about', 'I write about Bengaluru''s lakes and cycle to most of my stories. Always looking for people to join lake clean-ups.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000018', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000018', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000018') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Varun Pillai', birth_year = 1986, gender = 'man',
  languages = array['Malayalam','English']::text[], home_area = 'Sarjapur Road', travel_km = 10,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Engineering manager',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000018';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000018';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000018', 'cycling', 'casual'),
  ('00000000-0000-4000-8000-000000000018', 'running', 'casual'),
  ('00000000-0000-4000-8000-000000000018', 'board_games', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000018', 'about', 'Dad of a 6 year old and a 3 year old. Looking for weekend playdates in the Sarjapur area and a cycling group for early Sunday rides.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000019', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000019', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000019') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Neha Gupta', birth_year = 1998, gender = 'woman',
  languages = array['Hindi','English']::text[], home_area = 'Bellandur', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Chartered accountant',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000019';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000019';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000019', 'yoga', 'casual'),
  ('00000000-0000-4000-8000-000000000019', 'movies', null),
  ('00000000-0000-4000-8000-000000000019', 'food', null),
  ('00000000-0000-4000-8000-000000000019', 'standup', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000019', 'about', 'CA by day and stand-up comedy regular by night. I can help anyone sort out their taxes or first investments.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000020', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000020', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000020') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Manish Patel', birth_year = 1991, gender = 'man',
  languages = array['Gujarati','Hindi','Kannada','English']::text[], home_area = 'Whitefield', travel_km = 20,
  free_slots = array['weekday_evening','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Owns a mobile repair shop',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000020';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000020';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000020', 'cricket', 'competitive'),
  ('00000000-0000-4000-8000-000000000020', 'food', null),
  ('00000000-0000-4000-8000-000000000020', 'cooking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000020', 'about', 'I fix phones and laptops for a living, so happy to help with tech problems. Weekend cricket in Whitefield, and I make a great dhokla.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000021', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000021', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000021') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Ishita Bose', birth_year = 2005, gender = 'woman',
  languages = array['Assamese','Bengali','Hindi','English']::text[], home_area = 'Jayanagar', travel_km = 5,
  free_slots = array['weekday_evening','weekend_afternoon','weekend_evening']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Student at Christ University, psychology',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000021';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000021';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000021', 'dance', null),
  ('00000000-0000-4000-8000-000000000021', 'books', null),
  ('00000000-0000-4000-8000-000000000021', 'volunteering', null),
  ('00000000-0000-4000-8000-000000000021', 'language', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000021', 'about', 'Second-year psychology student, in the college theatre club. Want to learn Kannada and teach Assamese or Bengali in return.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000022', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000022', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000022') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Abhishek Rao', birth_year = 1997, gender = 'man',
  languages = array['Kannada','Hindi','English']::text[], home_area = 'HSR Layout', travel_km = 10,
  free_slots = array['weekday_morning','weekday_evening','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Fitness trainer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000022';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000022';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000022', 'gym', 'casual'),
  ('00000000-0000-4000-8000-000000000022', 'running', 'casual'),
  ('00000000-0000-4000-8000-000000000022', 'yoga', 'competitive'),
  ('00000000-0000-4000-8000-000000000022', 'swimming', 'beginner');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000022', 'about', 'I coach strength training in HSR. Morning runs at Agara and HSR BDA complex, happy to train with beginners for free on Sundays.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000023', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000023', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000023') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Swathi Raman', birth_year = 1989, gender = 'woman',
  languages = array['Tamil','English']::text[], home_area = 'Indiranagar', travel_km = 10,
  free_slots = array['weekend_afternoon','weekend_evening']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Architect',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000023';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000023';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000023', 'art', null),
  ('00000000-0000-4000-8000-000000000023', 'photography', null),
  ('00000000-0000-4000-8000-000000000023', 'travel', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000023', 'about', 'Weekend pottery at a studio in Indiranagar and sketching heritage buildings. Looking for people for a photowalk in old Bengaluru.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000024', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000024', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000024') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Harsha Vardhan', birth_year = 2000, gender = 'man',
  languages = array['Telugu','English','Hindi']::text[], home_area = 'Yelahanka', travel_km = 20,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Aerospace engineer at HAL',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000024';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000024';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000024', 'travel', null),
  ('00000000-0000-4000-8000-000000000024', 'cricket', 'beginner');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000024', 'about', 'Ride a Royal Enfield and do a weekend ride to Nandi Hills or Skandagiri every month. Looking for a riding group.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000025', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000025', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000025') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Riya Malhotra', birth_year = 1996, gender = 'woman',
  languages = array['Punjabi','Hindi','English']::text[], home_area = 'Koramangala', travel_km = 5,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','tickets']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Marketing lead',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000025';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000025';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000025', 'gigs', null),
  ('00000000-0000-4000-8000-000000000025', 'food', null),
  ('00000000-0000-4000-8000-000000000025', 'travel', null),
  ('00000000-0000-4000-8000-000000000025', 'dance', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000025', 'about', 'I go to every gig I can and usually have a spare ticket to sell at face value. Punjabi food snob, Bollywood dance class on Tuesdays.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000026', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000026', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000026') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Kiran Kumar', birth_year = 1978, gender = 'prefer_not_to_say',
  languages = array['Kannada','English']::text[], home_area = 'Vijayanagar', travel_km = 10,
  free_slots = array['weekday_evening','weekend_morning']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Government school teacher',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000026';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000026';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000026', 'volunteering', null),
  ('00000000-0000-4000-8000-000000000026', 'cricket', 'casual'),
  ('00000000-0000-4000-8000-000000000026', 'books', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000026', 'about', 'I teach maths at a government school and run free weekend tuitions. I need volunteers who can teach English and computers.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000027', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000027', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000027') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Deepa Venkatesh', birth_year = 1971, gender = 'woman',
  languages = array['Kannada','Tamil','English']::text[], home_area = 'Jayanagar', travel_km = 10,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Homemaker and home chef',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000027';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000027';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000027', 'cooking', null),
  ('00000000-0000-4000-8000-000000000027', 'food', null),
  ('00000000-0000-4000-8000-000000000027', 'gardening', null),
  ('00000000-0000-4000-8000-000000000027', 'walking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000027', 'about', 'I cook traditional Karnataka meals and teach small groups at home. Love walking groups, especially other women over 50.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000028', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000028', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000028') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Suresh Babu', birth_year = 1959, gender = 'man',
  languages = array['Kannada','English','Hindi']::text[], home_area = 'Malleshwaram', travel_km = 20,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Retired scientist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000028';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000028';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000028', 'chess', null),
  ('00000000-0000-4000-8000-000000000028', 'books', null),
  ('00000000-0000-4000-8000-000000000028', 'walking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000028', 'about', 'Retired from IISc after forty years. I play chess at the Malleshwaram club and go birding at Hesaraghatta on Sunday mornings.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000029', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000029', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000029') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Nandini Prasad', birth_year = 1995, gender = 'woman',
  languages = array['Kannada','English']::text[], home_area = 'BTM Layout', travel_km = 5,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Nurse at a private hospital',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000029';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000029';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000029', 'running', 'beginner'),
  ('00000000-0000-4000-8000-000000000029', 'yoga', 'casual'),
  ('00000000-0000-4000-8000-000000000029', 'baking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000029', 'about', 'Rotating shifts, so I run when I can. Training for my first 10K and want a running buddy at a slow pace.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000030', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000030', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000030') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Akash Mehta', birth_year = 1999, gender = 'man',
  languages = array['Hindi','Gujarati','English']::text[], home_area = 'Bellandur', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Investment banking analyst',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000030';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000030';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000030', 'gym', 'casual');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000030', 'about', 'Play squash after work and want a regular opponent of intermediate level. Always happy to talk markets.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000031', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000031', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000031') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Tanvi Joshi', birth_year = 2002, gender = 'woman',
  languages = array['Marathi','Hindi','Kannada','English']::text[], home_area = 'Malleshwaram', travel_km = 10,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Classical dancer and dance teacher',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000031';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000031';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000031', 'dance', null),
  ('00000000-0000-4000-8000-000000000031', 'yoga', 'competitive');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000031', 'about', 'Bharatanatyam since I was six. I teach a free adult beginners'' batch on Saturdays.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000032', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000032', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000032') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Gautam Khanna', birth_year = 1992, gender = 'man',
  languages = array['Hindi','English']::text[], home_area = 'Indiranagar', travel_km = 20,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Lawyer, corporate',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000032';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000032';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000032', 'tennis', 'competitive'),
  ('00000000-0000-4000-8000-000000000032', 'books', null),
  ('00000000-0000-4000-8000-000000000032', 'quizzing', null),
  ('00000000-0000-4000-8000-000000000032', 'movies', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000032', 'about', 'Tennis at 6 AM on weekdays at the club, looking for a hitting partner. Quiz nights on Thursdays at a pub in Indiranagar.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000033', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000033', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000033') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Bhavana Rao', birth_year = 1997, gender = 'woman',
  languages = array['Kannada','Telugu','English']::text[], home_area = 'Kalyan Nagar', travel_km = 5,
  free_slots = array['weekend_morning','weekend_evening']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'HR business partner',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000033';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000033';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000033', 'running', 'beginner'),
  ('00000000-0000-4000-8000-000000000033', 'baking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000033', 'about', 'My indie dog Biscuit needs friends. Looking for a weekend dog-walking group in Kalyan Nagar or Hennur.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000034', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000034', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000034') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Ravi Shankar', birth_year = 1984, gender = 'man',
  languages = array['Tamil','Kannada']::text[], home_area = 'JP Nagar', travel_km = 10,
  free_slots = array['weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Auto workshop owner',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000034';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000034';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000034', 'cricket', 'casual'),
  ('00000000-0000-4000-8000-000000000034', 'cooking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000034', 'about', 'Fix bikes all week, ride them on Sundays. Can help anyone learn basic bike maintenance.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000035', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000035', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000035') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Anjali Nair', birth_year = 2000, gender = 'woman',
  languages = array['Malayalam','English','Hindi']::text[], home_area = 'HSR Layout', travel_km = 10,
  free_slots = array['weekday_morning','weekday_evening']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Content writer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000035';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000035';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000035', 'writing', null),
  ('00000000-0000-4000-8000-000000000035', 'books', null),
  ('00000000-0000-4000-8000-000000000035', 'coworking', null),
  ('00000000-0000-4000-8000-000000000035', 'cafes', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000035', 'about', 'Freelance writer looking for a co-working buddy at cafes in HSR. Book swaps welcome.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000036', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000036', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000036') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Sameer Qureshi', birth_year = 1996, gender = 'man',
  languages = array['Urdu','Hindi','Telugu','English']::text[], home_area = 'Frazer Town', travel_km = 20,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Photographer, weddings and street',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000036';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000036';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000036', 'photography', null),
  ('00000000-0000-4000-8000-000000000036', 'food', null),
  ('00000000-0000-4000-8000-000000000036', 'travel', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000036', 'about', 'Lead photowalks through Shivajinagar and Russell Market. Love a good kebab trail.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000037', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000037', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000037') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Keerthi Suresh', birth_year = 2003, gender = 'woman',
  languages = array['Kannada','English']::text[], home_area = 'Rajajinagar', travel_km = 5,
  free_slots = array['weekday_evening','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'MBA student, IIM Bangalore',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000037';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000037';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000037', 'badminton', 'beginner'),
  ('00000000-0000-4000-8000-000000000037', 'quizzing', null),
  ('00000000-0000-4000-8000-000000000037', 'coworking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000037', 'about', 'Preparing for placements and casing competitions. Badminton is my break, intermediate level.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000038', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000038', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000038') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Tarun Bhatia', birth_year = 1987, gender = 'man',
  languages = array['Punjabi','Hindi','English']::text[], home_area = 'Whitefield', travel_km = 10,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Cloud architect',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000038';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000038';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000038', 'cycling', 'casual'),
  ('00000000-0000-4000-8000-000000000038', 'running', 'casual'),
  ('00000000-0000-4000-8000-000000000038', 'board_games', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000038', 'about', 'Cycle 50 km every Sunday on the Hoskote route. Dad of twins who are obsessed with Catan.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000039', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000039', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000039') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Aishwarya Menon', birth_year = 1998, gender = 'woman',
  languages = array['Malayalam','English','Hindi']::text[], home_area = 'Ulsoor', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','tickets']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Event manager',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000039';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000039';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000039', 'gigs', null),
  ('00000000-0000-4000-8000-000000000039', 'dance', null),
  ('00000000-0000-4000-8000-000000000039', 'travel', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000039', 'about', 'Events are my job, so I often have extra passes for concerts and festivals. Love Ulsoor Lake evening walks.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000040', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000040', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000040') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Vivek Chandra', birth_year = 1976, gender = 'man',
  languages = array['Hindi','English']::text[], home_area = 'Sadashivanagar', travel_km = 20,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Cardiologist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000040';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000040';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000040', 'running', 'competitive'),
  ('00000000-0000-4000-8000-000000000040', 'books', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000040', 'about', 'Run four mornings a week around Sankey. Happy to join a walking group for people who are starting exercise late.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000041', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000041', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000041') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Sanjana Gowda', birth_year = 2006, gender = 'woman',
  languages = array['Kannada','English']::text[], home_area = 'Basavanagudi', travel_km = 5,
  free_slots = array['weekday_evening','weekend_afternoon']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Student, BMS College',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000041';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000041';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000041', 'dance', null),
  ('00000000-0000-4000-8000-000000000041', 'coworking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000041', 'about', 'Roller skater, anime watcher, and engineering student. Looking for people to skate with in Cubbon Park.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000042', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000042', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000042') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Naveen Reddy', birth_year = 1993, gender = 'man',
  languages = array['Telugu','English']::text[], home_area = 'Electronic City', travel_km = 10,
  free_slots = array['weekday_morning','weekday_evening']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'DevOps engineer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000042';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000042';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000042', 'cricket', 'casual'),
  ('00000000-0000-4000-8000-000000000042', 'gym', 'casual');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000042', 'about', 'Commute from HSR to Electronic City every day; happy to carpool. Weekend cricket and gym.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000043', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000043', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000043') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Pallavi Desai', birth_year = 1990, gender = 'woman',
  languages = array['Kannada','Marathi','English']::text[], home_area = 'Koramangala', travel_km = 10,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Pediatric dentist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000043';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000043';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000043', 'baking', null),
  ('00000000-0000-4000-8000-000000000043', 'yoga', 'competitive'),
  ('00000000-0000-4000-8000-000000000043', 'books', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000043', 'about', 'Mom of a four-year-old looking for playdates and parents to swap notes with. Morning yoga at a studio in Koramangala.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000044', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000044', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000044') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Rajat Kapoor', birth_year = 2001, gender = 'man',
  languages = array['Hindi','English']::text[], home_area = 'HSR Layout', travel_km = 20,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','flatmate']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Product analyst',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000044';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000044';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000044', 'pickleball', 'competitive'),
  ('00000000-0000-4000-8000-000000000044', 'food', null),
  ('00000000-0000-4000-8000-000000000044', 'standup', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000044', 'about', 'Pickleball addict, plays at HSR courts most evenings. Looking for a flatmate for a 2BHK near Sector 2.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000045', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000045', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000045') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Chaitra Hegde', birth_year = 1996, gender = 'woman',
  languages = array['Kannada','English']::text[], home_area = 'Banashankari', travel_km = 5,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Kannada news anchor',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000045';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000045';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000045', 'writing', null),
  ('00000000-0000-4000-8000-000000000045', 'books', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000045', 'about', 'I act in Kannada amateur theatre and host a monthly reading of Kuvempu and Karanth. Newcomers learning Kannada are welcome.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000046', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000046', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000046') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Yash Agarwal', birth_year = 2004, gender = 'man',
  languages = array['Hindi','English']::text[], home_area = 'Koramangala', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Startup intern, CS from IIT Delhi',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000046';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000046';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000046', 'chess', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000046', 'about', 'Hackathons every month, blitz chess every night. Looking for teammates for the next big hackathon.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000047', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000047', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000047') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Fatima Sheikh', birth_year = 1999, gender = 'woman',
  languages = array['Urdu','Hindi','English']::text[], home_area = 'Shivajinagar', travel_km = 10,
  free_slots = array['weekend_afternoon','weekend_evening']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Fashion designer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000047';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000047';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000047', 'art', null),
  ('00000000-0000-4000-8000-000000000047', 'food', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000047', 'about', 'Run a small thrift and upcycling label. Love flea markets, sketching, and Commercial Street on a Sunday.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000048', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000048', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000048') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Joel Thomas', birth_year = 1997, gender = 'man',
  languages = array['Khasi','English','Hindi']::text[], home_area = 'Hennur', travel_km = 20,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','tickets']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Music producer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000048';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000048';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000048', 'gigs', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000048', 'about', 'Play bass in a band that gigs at small venues. Looking for a drummer and anyone who likes open mics.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000049', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000049', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000049') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Tara Krishnamurthy', birth_year = 1968, gender = 'woman',
  languages = array['Kannada','Tamil','English']::text[], home_area = 'Jayanagar', travel_km = 5,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Retired school principal',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000049';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000049';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000049', 'books', null),
  ('00000000-0000-4000-8000-000000000049', 'volunteering', null),
  ('00000000-0000-4000-8000-000000000049', 'walking', null),
  ('00000000-0000-4000-8000-000000000049', 'gardening', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000049', 'about', 'I volunteer with an adult literacy NGO and walk around Jayanagar 4th Block every morning. Looking for a reading circle.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000050', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000050', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000050') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Mohan Lal', birth_year = 1962, gender = 'man',
  languages = array['Hindi','Rajasthani','English']::text[], home_area = 'Rajajinagar', travel_km = 10,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Retired railway officer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000050';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000050';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000050', 'chess', null),
  ('00000000-0000-4000-8000-000000000050', 'walking', null),
  ('00000000-0000-4000-8000-000000000050', 'yoga', 'competitive');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000050', 'about', 'Lived here 25 years after the railways posted me. Chess every evening at the park; anyone above 1200 welcome.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000051', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000051', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000051') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Prerna Saxena', birth_year = 1995, gender = 'woman',
  languages = array['Hindi','English']::text[], home_area = 'Bellandur', travel_km = 10,
  free_slots = array['weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Product manager',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000051';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000051';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000051', 'running', 'casual'),
  ('00000000-0000-4000-8000-000000000051', 'trekking', 'competitive'),
  ('00000000-0000-4000-8000-000000000051', 'travel', null),
  ('00000000-0000-4000-8000-000000000051', 'yoga', 'casual');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000051', 'about', 'Ran the Bengaluru 10K last year, training for a half marathon. Looking for a long-run group on Sunday mornings.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000052', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000052', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000052') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Darshan Shetty', birth_year = 2002, gender = 'man',
  languages = array['Kannada','Tulu','English']::text[], home_area = 'Kalyan Nagar', travel_km = 20,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','groups','flatmate']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Junior architect',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000052';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000052';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000052', 'football', 'competitive'),
  ('00000000-0000-4000-8000-000000000052', 'gym', 'beginner'),
  ('00000000-0000-4000-8000-000000000052', 'art', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000052', 'about', 'Need a flatmate in Kalyan Nagar from January. Play 7-a-side football twice a week.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000053', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000053', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000053') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Hema Srinivas', birth_year = 1982, gender = 'woman',
  languages = array['Kannada','English']::text[], home_area = 'Malleshwaram', travel_km = 5,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Bank branch manager',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000053';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000053';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000053', 'cooking', null),
  ('00000000-0000-4000-8000-000000000053', 'walking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000053', 'about', 'Mother of a teenager, learning veena again after 20 years. Would love to meet other adults learning an instrument.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000054', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000054', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000054') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Arjun Nambiar', birth_year = 1991, gender = 'man',
  languages = array['Malayalam','English']::text[], home_area = 'Indiranagar', travel_km = 10,
  free_slots = array['weekday_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Restaurant owner',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000054';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000054';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000054', 'food', null),
  ('00000000-0000-4000-8000-000000000054', 'cooking', null),
  ('00000000-0000-4000-8000-000000000054', 'football', 'competitive'),
  ('00000000-0000-4000-8000-000000000054', 'travel', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000054', 'about', 'I run a Kerala restaurant in Indiranagar. Monday is my off day for football or trying other restaurants.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000055', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000055', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000055') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Zoya Siddiqui', birth_year = 2000, gender = 'woman',
  languages = array['Urdu','Hindi','English']::text[], home_area = 'Koramangala', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Data scientist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000055';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000055';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000055', 'books', null),
  ('00000000-0000-4000-8000-000000000055', 'chess', null),
  ('00000000-0000-4000-8000-000000000055', 'writing', null),
  ('00000000-0000-4000-8000-000000000055', 'cafes', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000055', 'about', 'Poetry, Urdu ghazals, and chess. Looking for a book club that reads South Asian writers.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000056', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000056', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000056') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Farhan Ali', birth_year = 1994, gender = 'man',
  languages = array['Urdu','Hindi','Kannada','English']::text[], home_area = 'RT Nagar', travel_km = 20,
  free_slots = array['weekday_evening','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Delivery operations lead',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000056';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000056';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000056', 'cricket', 'competitive'),
  ('00000000-0000-4000-8000-000000000056', 'food', null),
  ('00000000-0000-4000-8000-000000000056', 'football', 'casual');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000056', 'about', 'Manage delivery operations, so I know every shortcut in North Bengaluru. Weekend cricket in RT Nagar.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000057', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000057', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000057') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Sara Abraham', birth_year = 1998, gender = 'woman',
  languages = array['Malayalam','English']::text[], home_area = 'Richmond Town', travel_km = 5,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Speech therapist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000057';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000057';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000057', 'swimming', 'beginner'),
  ('00000000-0000-4000-8000-000000000057', 'baking', null),
  ('00000000-0000-4000-8000-000000000057', 'volunteering', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000057', 'about', 'Swim at the Richmond Town pool and volunteer with an autism support group. Dog mom to a beagle.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000058', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000058', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000058') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Neil D''Souza', birth_year = 1985, gender = 'man',
  languages = array['Konkani','English','Kannada']::text[], home_area = 'Cooke Town', travel_km = 10,
  free_slots = array['weekend_afternoon','weekend_evening']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Teacher at an international school',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000058';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000058';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000058', 'quizzing', null),
  ('00000000-0000-4000-8000-000000000058', 'football', 'casual'),
  ('00000000-0000-4000-8000-000000000058', 'books', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000058', 'about', 'Run a monthly pub quiz and coach under-12 football. Dad of two quiz-obsessed kids.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000059', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000059', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000059') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Mohammed Rafiq', birth_year = 1974, gender = 'man',
  languages = array['Urdu','Kannada','Tamil','English']::text[], home_area = 'Shivajinagar', travel_km = 10,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Owns a spice shop',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000059';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000059';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000059', 'food', null),
  ('00000000-0000-4000-8000-000000000059', 'cooking', null),
  ('00000000-0000-4000-8000-000000000059', 'walking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000059', 'about', 'Third generation in Russell Market. I take people on food walks through Shivajinagar during Ramadan.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000060', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000060', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000060') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Kavya Murthy', birth_year = 2007, gender = 'woman',
  languages = array['Kannada','English']::text[], home_area = 'Jayanagar', travel_km = 20,
  free_slots = array['weekday_evening','weekend_afternoon']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'First-year student, Mount Carmel College',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000060';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000060';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000060', 'dance', null),
  ('00000000-0000-4000-8000-000000000060', 'coworking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000060', 'about', 'Just started college, looking for friends who like K-pop dance covers. Also preparing for CA foundation.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000061', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000061', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000061') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Ritu Verma', birth_year = 1993, gender = 'woman',
  languages = array['Hindi','Bhojpuri','English']::text[], home_area = 'Whitefield', travel_km = 5,
  free_slots = array['weekend_morning','weekend_evening']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Business analyst',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000061';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000061';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000061', 'yoga', 'beginner'),
  ('00000000-0000-4000-8000-000000000061', 'cooking', null),
  ('00000000-0000-4000-8000-000000000061', 'movies', null),
  ('00000000-0000-4000-8000-000000000061', 'travel', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000061', 'about', 'Moved from Gurgaon six months ago with my husband. Looking for friends for weekend getaways to Coorg or Chikmagalur.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000062', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000062', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000062') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Sunil Jose', birth_year = 1980, gender = 'man',
  languages = array['Malayalam','Kannada','English']::text[], home_area = 'Kanakapura Road', travel_km = 10,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Farmer and organic produce seller',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000062';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000062';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000062', 'gardening', null),
  ('00000000-0000-4000-8000-000000000062', 'cooking', null),
  ('00000000-0000-4000-8000-000000000062', 'trekking', 'competitive'),
  ('00000000-0000-4000-8000-000000000062', 'volunteering', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000062', 'about', 'I grow vegetables on a small farm near Kanakapura and run weekend farm visits. Happy to teach composting.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000063', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000063', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000063') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Anusha Rao', birth_year = 1999, gender = 'woman',
  languages = array['Kannada','Telugu','English']::text[], home_area = 'Hebbal', travel_km = 10,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Air traffic controller',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000063';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000063';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000063', 'swimming', 'casual'),
  ('00000000-0000-4000-8000-000000000063', 'running', 'competitive'),
  ('00000000-0000-4000-8000-000000000063', 'trekking', 'beginner');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000063', 'about', 'Shift work, so I like flexible fitness plans. Swimming three times a week, open to a triathlon training group.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000064', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000064', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000064') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Pranav Kulkarni', birth_year = 1996, gender = 'man',
  languages = array['Marathi','Hindi','English']::text[], home_area = 'Koramangala', travel_km = 20,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Game developer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000064';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000064';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000064', 'board_games', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000064', 'about', 'Make mobile games for a living. Host a board-game night every Friday; we play Catan, Codenames and anything new.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000065', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000065', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000065') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Leela Thomas', birth_year = 1966, gender = 'woman',
  languages = array['Malayalam','English']::text[], home_area = 'Cooke Town', travel_km = 5,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Retired nurse',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000065';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000065';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000065', 'gardening', null),
  ('00000000-0000-4000-8000-000000000065', 'walking', null),
  ('00000000-0000-4000-8000-000000000065', 'volunteering', null),
  ('00000000-0000-4000-8000-000000000065', 'books', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000065', 'about', 'Retired after 35 years of nursing. Volunteer at a palliative care centre and grow orchids.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000066', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000066', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000066') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Vinay Gowda', birth_year = 1988, gender = 'man',
  languages = array['Kannada']::text[], home_area = 'Hebbal', travel_km = 10,
  free_slots = array['weekday_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Police sub-inspector',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000066';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000066';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000066', 'cricket', 'casual'),
  ('00000000-0000-4000-8000-000000000066', 'gym', 'casual'),
  ('00000000-0000-4000-8000-000000000066', 'volunteering', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000066', 'about', 'Duty hours are unpredictable. Play cricket when I can and help with road safety drives in schools.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000067', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000067', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000067') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Shalini Arora', birth_year = 1991, gender = 'woman',
  languages = array['Punjabi','Hindi','English']::text[], home_area = 'Sarjapur Road', travel_km = 10,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Interior designer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000067';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000067';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000067', 'art', null),
  ('00000000-0000-4000-8000-000000000067', 'baking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000067', 'about', 'Mom of one, runs a small design studio. Pottery class on Saturdays, looking for a parents'' art club.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000068', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000068', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000068') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Kunal Shah', birth_year = 1997, gender = 'man',
  languages = array['Gujarati','Hindi','English']::text[], home_area = 'HSR Layout', travel_km = 20,
  free_slots = array['weekday_evening','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Product manager at a gaming company',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000068';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000068';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000068', 'pickleball', 'competitive'),
  ('00000000-0000-4000-8000-000000000068', 'tennis', 'beginner'),
  ('00000000-0000-4000-8000-000000000068', 'board_games', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000068', 'about', 'Love racket sports. Pickleball on weekday nights, tennis on Sunday mornings.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000069', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000069', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000069') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Revathi Iyer', birth_year = 1986, gender = 'woman',
  languages = array['Tamil','Kannada','English']::text[], home_area = 'Malleshwaram', travel_km = 5,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Violinist and PhD researcher at IISc',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000069';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000069';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000069', 'books', null),
  ('00000000-0000-4000-8000-000000000069', 'cycling', 'casual');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000069', 'about', 'Play Carnatic violin and research climate science. I cycle to IISc and would join a weekend cycling group.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000070', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000070', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000070') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Amit Tiwari', birth_year = 2000, gender = 'man',
  languages = array['Hindi','English']::text[], home_area = 'BTM Layout', travel_km = 10,
  free_slots = array['weekday_evening','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups','flatmate']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Customer support lead',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000070';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000070';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000070', 'cricket', 'casual'),
  ('00000000-0000-4000-8000-000000000070', 'gym', 'casual'),
  ('00000000-0000-4000-8000-000000000070', 'coworking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000070', 'about', 'Preparing for UPSC alongside work. Looking for a study partner and a flatmate in BTM 2nd Stage.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000071', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000071', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000071') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Megha Pai', birth_year = 1994, gender = 'woman',
  languages = array['Konkani','Kannada','English']::text[], home_area = 'Basavanagudi', travel_km = 10,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Wildlife biologist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000071';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000071';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000071', 'trekking', 'casual'),
  ('00000000-0000-4000-8000-000000000071', 'photography', null),
  ('00000000-0000-4000-8000-000000000071', 'volunteering', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000071', 'about', 'Lead birdwalks at Lalbagh and Hesaraghatta on weekends. Can teach anyone to identify 30 birds in a morning.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000072', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000072', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000072') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Ashwin Raj', birth_year = 1998, gender = 'man',
  languages = array['Tamil','English']::text[], home_area = 'Whitefield', travel_km = 20,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','groups','tickets']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Sales executive',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000072';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000072';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000072', 'football', 'competitive'),
  ('00000000-0000-4000-8000-000000000072', 'gym', 'beginner'),
  ('00000000-0000-4000-8000-000000000072', 'gigs', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000072', 'about', 'Football twice a week and gym the rest. Tamil indie music fan, always up for a gig.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000073', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000073', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000073') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Nisha Fernandes', birth_year = 1989, gender = 'woman',
  languages = array['Konkani','English','Hindi']::text[], home_area = 'Frazer Town', travel_km = 5,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Single mom, runs a daycare',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000073';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000073';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000073', 'baking', null),
  ('00000000-0000-4000-8000-000000000073', 'dance', null),
  ('00000000-0000-4000-8000-000000000073', 'cooking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000073', 'about', 'Run a small daycare in Frazer Town. Love Zumba and Goan baking, looking for other single parents to connect with.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000074', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000074', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000074') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Pradeep Kumar', birth_year = 1971, gender = 'man',
  languages = array['Kannada','English']::text[], home_area = 'Banashankari', travel_km = 10,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Accountant, small business',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000074';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000074';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000074', 'walking', null),
  ('00000000-0000-4000-8000-000000000074', 'yoga', 'casual'),
  ('00000000-0000-4000-8000-000000000074', 'chess', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000074', 'about', 'Want a morning walking group in Banashankari 2nd Stage. I also play chess, mostly with my grandson.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000075', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000075', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000075') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Isha Mehra', birth_year = 2001, gender = 'woman',
  languages = array['Hindi','English']::text[], home_area = 'Indiranagar', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','groups','tickets']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Copywriter at an ad agency',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000075';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000075';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000075', 'standup', null),
  ('00000000-0000-4000-8000-000000000075', 'writing', null),
  ('00000000-0000-4000-8000-000000000075', 'gigs', null),
  ('00000000-0000-4000-8000-000000000075', 'trekking', 'casual');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000075', 'about', 'Do open mics at comedy clubs. Grew up in the hills and miss trekking.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000076', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000076', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000076') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Rohit Nair', birth_year = 1995, gender = 'man',
  languages = array['Malayalam','English']::text[], home_area = 'Marathahalli', travel_km = 20,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Embedded systems engineer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000076';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000076';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000076', 'cycling', 'competitive'),
  ('00000000-0000-4000-8000-000000000076', 'trekking', 'beginner'),
  ('00000000-0000-4000-8000-000000000076', 'travel', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000076', 'about', 'Bike-packing trips to the Western Ghats. Looking for a group for a Coorg ride next month.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000077', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000077', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000077') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Suma Gowda', birth_year = 1978, gender = 'woman',
  languages = array['Kannada','English']::text[], home_area = 'Yelahanka', travel_km = 5,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Agricultural scientist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000077';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000077';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000077', 'gardening', null),
  ('00000000-0000-4000-8000-000000000077', 'cooking', null),
  ('00000000-0000-4000-8000-000000000077', 'walking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000077', 'about', 'Work at an agricultural research station. Happy to help people start terrace gardens.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000078', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000078', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000078') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Ajay Menon', birth_year = 1982, gender = 'man',
  languages = array['Malayalam','English','Hindi']::text[], home_area = 'Koramangala', travel_km = 10,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Startup CFO',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000078';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000078';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000078', 'running', 'casual');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000078', 'about', 'Two startups, one exit. Mentor founders on fundraising; run 10K every Sunday.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000079', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000079', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000079') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Lavanya Krishnan', birth_year = 1997, gender = 'woman',
  languages = array['Tamil','English']::text[], home_area = 'Jayanagar', travel_km = 10,
  free_slots = array['weekday_evening','weekend_afternoon']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Speech pathologist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000079';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000079';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000079', 'books', null),
  ('00000000-0000-4000-8000-000000000079', 'writing', null),
  ('00000000-0000-4000-8000-000000000079', 'cafes', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000079', 'about', 'Bookworm who runs a Tamil literature circle. Want to try more cafes in South Bengaluru.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000080', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000080', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000080') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Hiroshi Tanaka', birth_year = 1990, gender = 'man',
  languages = array['Japanese','English']::text[], home_area = 'Whitefield', travel_km = 20,
  free_slots = array['weekday_evening','weekend_morning']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Automotive engineer on assignment from Japan',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000080';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000080';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000080', 'language', null),
  ('00000000-0000-4000-8000-000000000080', 'cycling', 'beginner'),
  ('00000000-0000-4000-8000-000000000080', 'cooking', null),
  ('00000000-0000-4000-8000-000000000080', 'food', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000080', 'about', 'On a three-year assignment. Want to learn Kannada and Hindi, happy to teach Japanese. Love South Indian breakfasts.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000081', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000081', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000081') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Clara Müller', birth_year = 1996, gender = 'woman',
  languages = array['German','English']::text[], home_area = 'Indiranagar', travel_km = 5,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Exchange researcher at NIMHANS',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000081';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000081';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000081', 'language', null),
  ('00000000-0000-4000-8000-000000000081', 'yoga', 'casual'),
  ('00000000-0000-4000-8000-000000000081', 'trekking', 'casual'),
  ('00000000-0000-4000-8000-000000000081', 'books', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000081', 'about', 'Here for a year. Looking for a German-English language exchange and weekend trips.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000082', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000082', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000082') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Pablo García', birth_year = 1993, gender = 'man',
  languages = array['Spanish','English']::text[], home_area = 'Koramangala', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Product engineer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000082';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000082';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000082', 'language', null),
  ('00000000-0000-4000-8000-000000000082', 'football', 'casual'),
  ('00000000-0000-4000-8000-000000000082', 'dance', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000082', 'about', 'Teach Spanish casually, dance salsa and play 5-a-side football. Want to learn Hindi.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000083', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000083', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000083') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Seo-yeon Kim', birth_year = 1999, gender = 'woman',
  languages = array['Korean','English']::text[], home_area = 'HSR Layout', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'UX designer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000083';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000083';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000083', 'language', null),
  ('00000000-0000-4000-8000-000000000083', 'food', null),
  ('00000000-0000-4000-8000-000000000083', 'dance', null),
  ('00000000-0000-4000-8000-000000000083', 'art', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000083', 'about', 'Moved from Seoul last year. Happy to teach Korean in exchange for Hindi or Kannada lessons, and love finding new street food.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000084', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000084', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000084') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Bhavesh Patel', birth_year = 1992, gender = 'man',
  languages = array['Gujarati','Hindi','English']::text[], home_area = 'Electronic City', travel_km = 20,
  free_slots = array['weekday_morning','weekday_evening']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Embedded engineer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000084';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000084';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000084', 'cricket', 'competitive'),
  ('00000000-0000-4000-8000-000000000084', 'cooking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000084', 'about', 'Drive from Bommanahalli to Electronic City daily, can share rides. New dad looking for parent friends.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000085', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000085', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000085') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Ramya Prakash', birth_year = 2000, gender = 'woman',
  languages = array['Kannada','English']::text[], home_area = 'Kalyan Nagar', travel_km = 5,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Physiotherapist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000085';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000085';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000085', 'running', 'beginner'),
  ('00000000-0000-4000-8000-000000000085', 'yoga', 'casual'),
  ('00000000-0000-4000-8000-000000000085', 'swimming', 'casual');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000085', 'about', 'Physio who runs, happy to help beginners avoid injury. Looking for an evening running group in Kalyan Nagar.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000086', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000086', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000086') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Sachin Hegde', birth_year = 1995, gender = 'man',
  languages = array['Kannada','Hindi','English']::text[], home_area = 'Rajajinagar', travel_km = 10,
  free_slots = array['weekday_evening','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Bank PO',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000086';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000086';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000086', 'cricket', 'casual'),
  ('00000000-0000-4000-8000-000000000086', 'quizzing', null),
  ('00000000-0000-4000-8000-000000000086', 'chess', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000086', 'about', 'Weekend cricket in Rajajinagar, and an old-school quizzer. Looking for a quiz team.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000087', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000087', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000087') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Gayatri Joshi', birth_year = 2003, gender = 'woman',
  languages = array['Marathi','Hindi','English']::text[], home_area = 'BTM Layout', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','flatmate','tickets']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Customer success at a SaaS startup',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000087';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000087';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000087', 'dance', null),
  ('00000000-0000-4000-8000-000000000087', 'gigs', null),
  ('00000000-0000-4000-8000-000000000087', 'food', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000087', 'about', 'Love dancing and live gigs. Have two extra tickets for a weekend concert and need a flatmate in BTM.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000088', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000088', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000088') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Arvind Subramanian', birth_year = 1956, gender = 'man',
  languages = array['Tamil','Kannada','English']::text[], home_area = 'Basavanagudi', travel_km = 20,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Retired professor of physics',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000088';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000088';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000088', 'books', null),
  ('00000000-0000-4000-8000-000000000088', 'chess', null),
  ('00000000-0000-4000-8000-000000000088', 'walking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000088', 'about', 'Retired from the Indian Institute of Science. Read everything, play correspondence chess, attend kutcheris in Gayana Samaja.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000089', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000089', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000089') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Poornima Rao', birth_year = 1990, gender = 'woman',
  languages = array['Kannada','Telugu','English']::text[], home_area = 'Hennur', travel_km = 5,
  free_slots = array['weekday_evening','weekend_afternoon']::text[], open_to = array['activity_partner','friends','tickets','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Wedding planner',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000089';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000089';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000089', 'gigs', null),
  ('00000000-0000-4000-8000-000000000089', 'food', null),
  ('00000000-0000-4000-8000-000000000089', 'cooking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000089', 'about', 'Plan weddings and corporate events. Often have spare tickets and happy to pass them on.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000090', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000090', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000090') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Vishal Gupta', birth_year = 1996, gender = 'man',
  languages = array['Hindi','English']::text[], home_area = 'Bellandur', travel_km = 10,
  free_slots = array['weekday_evening','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'SRE at a big tech company',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000090';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000090';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000090', 'trekking', 'casual'),
  ('00000000-0000-4000-8000-000000000090', 'gym', 'casual'),
  ('00000000-0000-4000-8000-000000000090', 'travel', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000090', 'about', 'Bouldering three times a week at a gym in Koramangala. Looking for climbing partners for outdoor routes in Ramanagara.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000091', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000091', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000091') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Maya Menon', birth_year = 2002, gender = 'woman',
  languages = array['Malayalam','English']::text[], home_area = 'Indiranagar', travel_km = 10,
  free_slots = array['weekday_evening','weekend_afternoon']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Illustrator',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000091';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000091';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000091', 'art', null),
  ('00000000-0000-4000-8000-000000000091', 'cafes', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000091', 'about', 'Freelance illustrator, sketches in cafes every weekend. Looking for an urban sketching group.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000092', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000092', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000092') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Kartik Iyer', birth_year = 1984, gender = 'man',
  languages = array['Tamil','English']::text[], home_area = 'JP Nagar', travel_km = 20,
  free_slots = array['weekend_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'IT consultant',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000092';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000092';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000092', 'tennis', 'competitive'),
  ('00000000-0000-4000-8000-000000000092', 'running', 'beginner');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000092', 'about', 'Tennis on weekends at JP Nagar courts. Dad of a 10-year-old who wants to learn tennis too.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000093', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000093', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000093') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Asha Kumari', birth_year = 1997, gender = 'woman',
  languages = array['Kannada','English']::text[], home_area = 'Hebbal', travel_km = 5,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Nurse at a government hospital',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000093';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000093';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000093', 'volunteering', null),
  ('00000000-0000-4000-8000-000000000093', 'walking', null),
  ('00000000-0000-4000-8000-000000000093', 'cooking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000093', 'about', 'Volunteer with blood donation drives. Long morning walks at Hebbal Lake.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000094', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000094', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000094') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Naman Jain', birth_year = 1999, gender = 'man',
  languages = array['Hindi','Marwari','English']::text[], home_area = 'Koramangala', travel_km = 10,
  free_slots = array['weekday_evening','weekend_evening']::text[], open_to = array['activity_partner','friends','tickets']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Marketing at a D2C brand',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000094';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000094';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000094', 'standup', null),
  ('00000000-0000-4000-8000-000000000094', 'food', null),
  ('00000000-0000-4000-8000-000000000094', 'gigs', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000094', 'about', 'Building a side project in D2C. Stand-up regular, always looking for new food spots.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000095', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000095', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000095') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Gopal Rao', birth_year = 1967, gender = 'man',
  languages = array['Kannada','Marathi','Hindi','English']::text[], home_area = 'Vijayanagar', travel_km = 10,
  free_slots = array['weekday_morning','weekend_morning']::text[], open_to = array['activity_partner','friends','groups','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Retired army officer',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000095';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000095';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000095', 'trekking', 'casual'),
  ('00000000-0000-4000-8000-000000000095', 'walking', null),
  ('00000000-0000-4000-8000-000000000095', 'volunteering', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000095', 'about', 'Served 30 years. Lead weekend treks for beginners and seniors around Bengaluru.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000096', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000096', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000096') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Shabnam Begum', birth_year = 1981, gender = 'woman',
  languages = array['Urdu','Kannada','Tamil']::text[], home_area = 'Shivajinagar', travel_km = 20,
  free_slots = array['weekday_morning']::text[], open_to = array['activity_partner','friends','help']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Runs a tailoring unit',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000096';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000096';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000096', 'cooking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000096', 'about', 'Run a small tailoring business. Teach stitching to young women free on weekday mornings.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000097', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000097', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000097') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Rahul Dsouza', birth_year = 2000, gender = 'man',
  languages = array['Konkani','Kannada','English']::text[], home_area = 'Whitefield', travel_km = 5,
  free_slots = array['weekday_morning','weekday_evening','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Football coach',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000097';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000097';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000097', 'football', 'beginner'),
  ('00000000-0000-4000-8000-000000000097', 'gym', 'casual'),
  ('00000000-0000-4000-8000-000000000097', 'running', 'casual');
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000097', 'about', 'Coach kids'' football. Organize 7-a-side games for adults every Saturday.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000098', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000098', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000098') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Priyanka Chopra S', birth_year = 1994, gender = 'woman',
  languages = array['Hindi','English']::text[], home_area = 'HSR Layout', travel_km = 10,
  free_slots = array['weekday_evening','weekend_morning']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Clinical psychologist',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000098';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000098';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000098', 'yoga', 'casual'),
  ('00000000-0000-4000-8000-000000000098', 'books', null),
  ('00000000-0000-4000-8000-000000000098', 'writing', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000098', 'about', 'Therapist who loves quiet weekends. Looking for a mindfulness meet-up group.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000099', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000099', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000099') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Ganesh Murthy', birth_year = 1987, gender = 'man',
  languages = array['Kannada','English']::text[], home_area = 'Jayanagar', travel_km = 10,
  free_slots = array['weekday_evening','weekend_morning']::text[], open_to = array['activity_partner','friends','groups']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Chartered accountant',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000099';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000099';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000099', 'chess', null),
  ('00000000-0000-4000-8000-000000000099', 'cricket', 'competitive'),
  ('00000000-0000-4000-8000-000000000099', 'quizzing', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000099', 'about', 'Weekend chess at the Jayanagar club. Happy to help young people with taxes and investing basics.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

insert into auth.users (id, instance_id, aud, role, phone, phone_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at)
values ('00000000-0000-4000-8000-000000000100', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', '910000000100', now(), '{"provider":"phone","providers":["phone"]}', '{}', now(), now())
on conflict (id) do nothing;
insert into public.profiles (id) values ('00000000-0000-4000-8000-000000000100') on conflict (id) do nothing;
update public.profiles set is_sample = true, full_name = 'Ruchi Tandon', birth_year = 1998, gender = 'woman',
  languages = array['Hindi','English']::text[], home_area = 'Indiranagar', travel_km = 20,
  free_slots = array['weekday_morning','weekend_afternoon']::text[], open_to = array['activity_partner','friends']::text[],
  meet_with = 'anyone', group_pref = 'either', work_field = 'Pastry chef',
  onboarding_step = 7, onboarded_at = now()
where id = '00000000-0000-4000-8000-000000000100';
delete from public.interests where user_id = '00000000-0000-4000-8000-000000000100';
insert into public.interests (user_id, activity, level) values
  ('00000000-0000-4000-8000-000000000100', 'baking', null),
  ('00000000-0000-4000-8000-000000000100', 'food', null),
  ('00000000-0000-4000-8000-000000000100', 'cooking', null);
insert into public.stories (user_id, prompt_key, body) values ('00000000-0000-4000-8000-000000000100', 'about', 'Make French pastries at a bakery in Indiranagar. Free on weekday afternoons for baking classes.')
on conflict (user_id, prompt_key) do update set body = excluded.body;

commit;
