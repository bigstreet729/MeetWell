# Setting up Lookingfor (no coding needed)

There are four parts. Parts 1 and 2 happen in the Supabase website. Part 3 gives
the app its two Supabase values. Part 4 runs the app on your phone.

> Never share or paste the **service_role** (secret) key anywhere, including
> in chat. The app doesn't need it.

## Part 1: Create the database tables

1. Open [supabase.com/dashboard](https://supabase.com/dashboard) and click your project.
2. In the left sidebar, click **SQL Editor**.
3. Click **+ New query** (or the **+** tab).
4. Open the file `supabase/migrations/20261218170000_profiles_interests_stories.sql`
   on GitHub, click the **Copy raw file** button (two overlapping squares), and
   paste it into the editor.
5. Click **Run** (bottom right). You should see "Success. No rows returned".
6. Check it worked: click **Table Editor** in the sidebar. You should see
   `profiles`, `interests` and `stories`. Under **Storage** you should see an
   `avatars` bucket.

### Updates to the database

When Claude adds a new file to `supabase/migrations/`, run just that file the
same way (SQL Editor, paste, Run), in date order. Each file only needs to run once.

- `20261218180000_looking_for.sql`: prompts with a timer, "I'm in" replies, matching.
- `20261218190000_private_matches.sql`: matches stay private; prompts show only to people who match.

### Sample people to match against (optional)

`supabase/seed/sample_profiles.sql` adds about 100 made-up Bengaluru profiles
(run it after the migrations). They can't sign in. To remove them later, run:

```
delete from auth.users where id in (select id from public.profiles where is_sample);
```

## Part 2: Turn on phone sign-in

1. In the sidebar, click **Authentication**, then **Sign In / Providers**.
2. Find **Phone** in the list and click it.
3. Switch on **Enable Phone provider**.
4. **SMS provider:** for now, while only you and a few friends test, pick
   **Twilio** and fill the fields with any placeholder text (for example
   `test`). Real texts won't be sent, so use test numbers (next step).
   Before inviting real people we'll set up a real Indian SMS provider together.
5. Find **Test Phone Numbers and OTPs** and add your test numbers, one per
   line, in this format (country code, no `+`, then `=` and a 6-digit code):

   ```
   919876543210=123456
   919876543211=654321
   ```

   Those numbers then sign in with that fixed code, and no SMS is sent.
6. Click **Save**.

## Part 3: Give the app its Supabase address and public key

**Done:** the `.env` file in this repo already holds them. Only redo this if the project changes.

1. In the sidebar, click **Project Settings** (gear icon), then **Data API**.
   Copy the **Project URL** (looks like `https://abcd1234.supabase.co`).
2. Click **API Keys**. Copy the **publishable** key (starts with
   `sb_publishable_`), or, on the "Legacy" tab, the **anon public** key.
   Both are designed to be inside apps; Row Level Security protects the data.
3. Either send both to Claude in the project chat, and they'll be added to the
   code for you, or create a file called `.env` in the project folder:

   ```
   EXPO_PUBLIC_SUPABASE_URL=https://abcd1234.supabase.co
   EXPO_PUBLIC_SUPABASE_KEY=sb_publishable_...
   ```

## Part 4: Try it on your phone

You need a laptop or desktop for this (the app's code runs from it, and your
phone loads it over Wi-Fi).

1. On your phone, install **Expo Go** from the Play Store or App Store.
2. On your computer, install **Node.js** (the "LTS" version) from
   [nodejs.org](https://nodejs.org).
3. Download the code: on the GitHub page for this repository, click the green
   **Code** button, then **Download ZIP**, and unzip it. (Pick the branch Claude
   tells you about first, if the work isn't merged yet.)
4. Open a terminal in that folder:
   - **Windows:** open the folder, click the address bar, type `cmd`, press Enter.
   - **Mac:** right-click the folder in Finder, **Services**, **New Terminal at Folder**.
5. Type these two commands, pressing Enter after each:

   ```
   npm install
   npx expo start
   ```

6. A QR code appears. Phone and computer must be on the same Wi-Fi.
   - **Android:** open Expo Go and tap **Scan QR code**.
   - **iPhone:** open the Camera app and point it at the QR code.
7. Sign in with one of your test numbers and its code, then go through the form.
8. Check it saved: in Supabase, **Table Editor**, `profiles` shows your row.

If the phone can't connect, stop the app (Ctrl+C) and run `npx expo start --tunnel`.
