// The choices offered on the sign-up screens. The stored value is the `id`;
// the database checks the fixed lists (see supabase/migrations).

export type Option = { id: string; label: string };

export const GENDERS: Option[] = [
  { id: 'woman', label: 'Woman' },
  { id: 'man', label: 'Man' },
  { id: 'non_binary', label: 'Non-binary' },
  { id: 'prefer_not_to_say', label: 'Prefer not to say' },
];

export const LANGUAGES: string[] = [
  'English', 'Kannada', 'Hindi', 'Tamil', 'Telugu', 'Malayalam', 'Marathi', 'Bengali', 'Urdu',
];

// Must match the names in the public.areas table (see supabase/migrations).
export const AREAS: string[] = [
  'Banashankari', 'Bannerghatta Road', 'Basavanagudi', 'Bellandur', 'BTM Layout', 'Cooke Town', 'Domlur',
  'Electronic City', 'Frazer Town', 'Hebbal', 'Hennur', 'HSR Layout', 'Indiranagar', 'Jayanagar', 'JP Nagar',
  'Kalyan Nagar', 'Kanakapura Road', 'Koramangala', 'Malleshwaram', 'Marathahalli', 'MG Road', 'Rajajinagar',
  'Richmond Town', 'RT Nagar', 'Sadashivanagar', 'Sarjapur Road', 'Shivajinagar', 'Ulsoor', 'Vijayanagar',
  'Whitefield', 'Yelahanka', 'Yeshwanthpur',
];

export const TRAVEL_KM = [2, 5, 10, 20] as const;

export const FREE_SLOTS: Option[] = [
  { id: 'weekday_morning', label: 'Weekday mornings' },
  { id: 'weekday_evening', label: 'Weekday evenings' },
  { id: 'weekend_morning', label: 'Weekend mornings' },
  { id: 'weekend_afternoon', label: 'Weekend afternoons' },
  { id: 'weekend_evening', label: 'Weekend evenings' },
];

export type Activity = { id: string; label: string; sport?: boolean };

export const ACTIVITIES: Activity[] = [
  { id: 'gym', label: 'Gym / workout', sport: true },
  { id: 'running', label: 'Running', sport: true },
  { id: 'walking', label: 'Walking' },
  { id: 'badminton', label: 'Badminton', sport: true },
  { id: 'tennis', label: 'Tennis', sport: true },
  { id: 'pickleball', label: 'Pickleball', sport: true },
  { id: 'cricket', label: 'Cricket', sport: true },
  { id: 'football', label: 'Football', sport: true },
  { id: 'cycling', label: 'Cycling', sport: true },
  { id: 'swimming', label: 'Swimming', sport: true },
  { id: 'yoga', label: 'Yoga', sport: true },
  { id: 'trekking', label: 'Trekking', sport: true },
  { id: 'board_games', label: 'Board games' },
  { id: 'chess', label: 'Chess' },
  { id: 'quizzing', label: 'Quizzing' },
  { id: 'dance', label: 'Dance' },
  { id: 'cooking', label: 'Cooking' },
  { id: 'baking', label: 'Baking' },
  { id: 'standup', label: 'Stand-up comedy' },
  { id: 'writing', label: 'Writing' },
  { id: 'gardening', label: 'Gardening' },
  { id: 'gigs', label: 'Gigs / live music' },
  { id: 'movies', label: 'Movies' },
  { id: 'cafes', label: 'Cafés' },
  { id: 'food', label: 'Food trails' },
  { id: 'coworking', label: 'Study / co-working' },
  { id: 'books', label: 'Book club' },
  { id: 'language', label: 'Language exchange' },
  { id: 'photography', label: 'Photography' },
  { id: 'art', label: 'Art / crafts' },
  { id: 'travel', label: 'Weekend trips' },
  { id: 'volunteering', label: 'Volunteering' },
];

export const MAX_INTERESTS = 10;

export const LEVELS: Option[] = [
  { id: 'beginner', label: 'Beginner' },
  { id: 'casual', label: 'Casual' },
  { id: 'competitive', label: 'Competitive' },
];

export const OPEN_TO: Option[] = [
  { id: 'activity_partner', label: 'Activity partner' },
  { id: 'friends', label: 'Hangouts and new friends' },
  { id: 'groups', label: 'Groups or crews' },
  { id: 'flatmate', label: 'Flatmate' },
  { id: 'help', label: 'Help or skill swap' },
  { id: 'tickets', label: 'Buying or selling tickets' },
];

export const MEET_WITH: Option[] = [
  { id: 'anyone', label: 'Anyone' },
  { id: 'same_gender', label: 'Same gender only' },
];

export const GROUP_PREF: Option[] = [
  { id: 'one_on_one', label: '1-on-1' },
  { id: 'groups', label: 'Groups' },
  { id: 'either', label: 'Either' },
];

export const STORY_PROMPTS: { id: string; label: string; placeholder: string }[] = [
  { id: 'about', label: 'About me', placeholder: 'Two or three lines about you' },
  { id: 'ask_me_about', label: 'Ask me about…', placeholder: 'Filter coffee, fantasy cricket, my cat…' },
  { id: 'new_to_blr', label: "I'm new to Bengaluru and…", placeholder: 'Or: I grew up here and know…' },
  { id: 'been_through', label: "Something I've been through…", placeholder: 'A move, a career change, a first marathon…' },
];

export const CATEGORIES: Option[] = [
  { id: 'activity_partner', label: 'Activity' },
  { id: 'friends', label: 'Hangout' },
  { id: 'groups', label: 'Group' },
  { id: 'flatmate', label: 'Flatmate' },
  { id: 'help', label: 'Help' },
  { id: 'tickets', label: 'Tickets' },
];

// How long a prompt stays open for replies.
export const TIMERS: { hours: number; label: string }[] = [
  { hours: 2, label: '2 hours' },
  { hours: 6, label: '6 hours' },
  { hours: 24, label: '1 day' },
  { hours: 72, label: '3 days' },
];

export const PROMPT_EXAMPLES: string[] = [
  'Badminton doubles in HSR after work',
  'Someone to run with at Cubbon Park on Sunday morning',
  'Board games night in Koramangala this weekend',
  'Flatmate for a 2BHK near BTM',
  'Spare ticket for a gig on Saturday',
  'Help moving a sofa in Indiranagar',
];

export const label = (list: Option[], id: string | null | undefined) =>
  list.find((o) => o.id === id)?.label ?? '';
