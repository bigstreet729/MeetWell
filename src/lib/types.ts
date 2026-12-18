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
