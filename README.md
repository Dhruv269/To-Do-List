# Daily Study & Portfolio Live Task Tracker

A single-file dark-mode study & portfolio task tracker with a built-in Pomodoro timer, subject progress tracking, confetti celebration, `localStorage` offline persistence, and **Supabase** cloud real-time sync.

## Files

- `index.html` — Complete frontend app (Tailwind CSS + `@supabase/supabase-js` v2 via CDN).
- `supabase_schema.sql` — PostgreSQL table, `updated_at` trigger, RLS policy, and Realtime publication setup.

## Supabase Cloud Sync Setup

1. Create a free project at [supabase.com](https://supabase.com).
2. Open **SQL Editor** in your Supabase dashboard, paste the contents of `supabase_schema.sql`, and click **Run**.
3. Open **Project Settings → API** and copy:
   - **Project URL** (`https://<project-ref>.supabase.co`)
   - **`anon` `public` key**
4. Open `index.html` (or your GitHub Pages deployment), click the **`Local Only • Setup DB`** pill in the header, paste your URL, Anon Key, and a Workspace Key (e.g. `dhruv-study`), and click **Save & Sync**.
   - Alternatively, you can hardcode `SUPABASE_DEFAULT_CONFIG` at the top of the `<script>` in `index.html`.
   - Use the same **Workspace Key** across devices to sync the same task list in real time.
