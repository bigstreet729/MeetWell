# Lookingfor

Find people in Bengaluru to play, hang out or get help with.

This is the mobile app: **Expo (React Native, TypeScript)** with **Supabase** for
sign-in and data.

## What's built so far

- Phone sign-in with a one-time SMS code (sign-up screen 1).
- The sign-up form, screens 2 to 7: basics with a selfie, where and when,
  interests (up to 10, with a level for sports), open to, comfort, and your
  story (can be skipped). Each screen saves as you go, so people can stop and
  pick up where they left off.
- A placeholder home screen with "Edit my profile" and "Sign out".
- Database: `profiles`, `interests` and `stories` tables, a private `avatars`
  photo bucket, Row Level Security on everything, and pgvector ready for AI
  matching later. See `supabase/migrations/`.

## Project layout

```
src/app/            screens (Expo Router: each file is a screen)
  _layout.tsx       decides which screen you see: sign-in, sign-up or home
  sign-in.tsx       screen 1: phone + code
  onboarding.tsx    screens 2-7 (sign-up)
  edit-profile.tsx  screens 2-7 again, to edit later
  index.tsx         home
src/components/     shared pieces: buttons, chips, the sign-up form
src/lib/            Supabase client, sign-in state, the lists of choices
supabase/migrations SQL that creates the database
docs/SETUP.md       step-by-step setup for Supabase and testing on a phone
```

## Setup

Follow [docs/SETUP.md](docs/SETUP.md).

## Commands

```bash
npm install          # once
npx expo start       # run the app; scan the QR code with Expo Go
npm run typecheck    # check the TypeScript
```
