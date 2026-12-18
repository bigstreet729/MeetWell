export type Profile = {
  id: string;
  full_name: string | null;
  birth_year: number | null;
  gender: string | null;
  languages: string[];
  photo_path: string | null;
  home_area: string | null;
  work_area: string | null;
  travel_km: number | null;
  free_slots: string[];
  open_to: string[];
  meet_with: string | null;
  group_pref: string | null;
  work_field: string | null;
  onboarding_step: number;
  onboarded_at: string | null;
};

export type Interest = { activity: string; level: string | null };

export type LookingFor = {
  id: number;
  user_id: string;
  body: string;
  activity: string | null;
  category: string;
  area: string | null;
  when_slot: string | null;
  expires_at: string;
  closed_at: string | null;
  created_at: string;
};

export type FeedItem = {
  post_id: number;
  body: string;
  activity: string | null;
  category: string;
  area: string | null;
  when_slot: string | null;
  expires_at: string;
  first_name: string;
  age: number | null;
  photo_path: string | null;
  distance_km: number | null;
  replied: boolean;
};

export type Match = {
  user_id: string;
  first_name: string;
  age: number | null;
  home_area: string | null;
  distance_km: number | null;
  photo_path: string | null;
  score: number;
  reasons: string[];
};

export type Reply = {
  user_id: string;
  first_name: string;
  age: number | null;
  home_area: string | null;
  photo_path: string | null;
  message: string;
  created_at: string;
};
