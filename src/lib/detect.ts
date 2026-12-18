// Reads a typed prompt and guesses its activity, kind, area and time, so the
// person only has to fix what we got wrong.
import { AREAS } from './options';

const ACTIVITY_WORDS: Record<string, string[]> = {
  gym: ['gym', 'workout', 'work out', 'lifting', 'weights', 'fitness'],
  running: ['run', 'runs', 'running', 'jog', 'jogging', 'marathon', '5k', '10k'],
  walking: ['walk', 'walks', 'walking'],
  badminton: ['badminton', 'shuttle'],
  tennis: ['tennis'],
  pickleball: ['pickleball'],
  cricket: ['cricket'],
  football: ['football', 'futsal', 'soccer'],
  cycling: ['cycling', 'cycle', 'bicycle'],
  swimming: ['swim', 'swimming', 'pool'],
  yoga: ['yoga'],
  trekking: ['trek', 'treks', 'trekking', 'hike', 'hiking', 'nandi hills'],
  board_games: ['board game', 'board games', 'boardgames', 'catan', 'game night', 'games night'],
  chess: ['chess'],
  quizzing: ['quiz', 'quizzing', 'trivia'],
  dance: ['dance', 'dancing', 'salsa', 'zumba'],
  cooking: ['cook', 'cooking'],
  baking: ['bake', 'baking'],
  standup: ['standup', 'stand-up', 'comedy', 'open mic'],
  writing: ['writing', 'poetry'],
  gardening: ['garden', 'gardening', 'plants'],
  gigs: ['gig', 'gigs', 'concert', 'concerts', 'live music'],
  movies: ['movie', 'movies', 'film', 'films', 'cinema'],
  cafes: ['cafe', 'cafes', 'café', 'coffee'],
  food: ['food', 'biryani', 'brunch', 'dinner', 'lunch', 'breakfast', 'dosa'],
  coworking: ['cowork', 'coworking', 'co-working', 'study', 'studying'],
  books: ['book', 'books', 'reading', 'book club'],
  language: ['language exchange', 'learn kannada', 'kannada', 'japanese', 'french', 'german', 'spanish'],
  photography: ['photo', 'photography', 'photowalk', 'photo walk'],
  art: ['art', 'painting', 'sketch', 'sketching', 'drawing'],
  travel: ['trip', 'road trip', 'getaway', 'weekend trip', 'coorg', 'chikmagalur'],
  volunteering: ['volunteer', 'volunteering', 'ngo', 'clean-up', 'cleanup'],
};

const CATEGORY_WORDS: Record<string, string[]> = {
  flatmate: ['flatmate', 'flatmates', 'roommate', 'room mate', '1bhk', '2bhk', '3bhk', 'flat share', 'house share', 'pg'],
  tickets: ['ticket', 'tickets', 'passes'],
  help: ['help', 'moving', 'shift', 'shifting', 'fix', 'repair', 'errand', 'errands', 'advice'],
  groups: ['group', 'groups', 'crew', 'team', 'club'],
  friends: ['hang out', 'hangout', 'chill', 'new friends', 'make friends', 'explore'],
};

const AREA_ALIASES: Record<string, string> = {
  hsr: 'HSR Layout', btm: 'BTM Layout', kora: 'Koramangala', 'e-city': 'Electronic City',
  ecity: 'Electronic City', 'cubbon park': 'MG Road', 'church street': 'MG Road', 'brigade road': 'MG Road',
  indiranagar: 'Indiranagar', 'indira nagar': 'Indiranagar', sarjapur: 'Sarjapur Road', kanakapura: 'Kanakapura Road',
  halasuru: 'Ulsoor', malleswaram: 'Malleshwaram', 'agara lake': 'HSR Layout', itpl: 'Whitefield',
};

function has(text: string, phrase: string) {
  const escaped = phrase.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  return new RegExp(`(^|[^a-z0-9])${escaped}([^a-z0-9]|$)`).test(text);
}

export type Detected = {
  activity: string | null;
  category: string;
  area: string | null;
  whenSlot: string | null;
};

export function detect(prompt: string): Detected {
  const t = prompt.toLowerCase();

  let category = 'activity_partner';
  for (const [cat, words] of Object.entries(CATEGORY_WORDS)) {
    if (words.some((w) => has(t, w))) {
      category = cat;
      break;
    }
  }

  let activity: string | null = null;
  // Longest phrases first, so "board games" wins over "games".
  const pairs = Object.entries(ACTIVITY_WORDS)
    .flatMap(([id, words]) => words.map((w) => [w, id] as const))
    .sort((a, b) => b[0].length - a[0].length);
  for (const [w, id] of pairs) {
    if (has(t, w)) {
      activity = id;
      break;
    }
  }

  let area: string | null = null;
  for (const a of AREAS) if (has(t, a.toLowerCase())) area = area ?? a;
  for (const [alias, a] of Object.entries(AREA_ALIASES)) if (!area && has(t, alias)) area = a;

  const weekend = /weekend|saturday|sunday|\bsat\b|\bsun\b/.test(t);
  const weekday = /weekday|monday|tuesday|wednesday|thursday|friday|after work|before work/.test(t);
  const morning = /morning|sunrise|early|breakfast/.test(t);
  const afternoon = /afternoon|lunch/.test(t);
  const evening = /evening|night|after work|dinner|tonight/.test(t);
  let whenSlot: string | null = null;
  if (weekend) whenSlot = morning ? 'weekend_morning' : afternoon ? 'weekend_afternoon' : evening ? 'weekend_evening' : null;
  else if (weekday || morning || evening) whenSlot = morning ? 'weekday_morning' : evening ? 'weekday_evening' : null;

  return { activity, category, area, whenSlot };
}
