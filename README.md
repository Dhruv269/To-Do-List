# Daily Study & Portfolio Live Task Tracker

A single-file dark-mode study & portfolio task tracker with a built-in Pomodoro timer, subject progress tracking, confetti celebration, `localStorage` offline persistence, and **Supabase** cloud real-time sync.

## Files

- `index.html` — Complete frontend app (Tailwind CSS + `@supabase/supabase-js` v2 via CDN), pre-configured with the live Supabase project (`study-portfolio-tracker`).
- `supabase_schema.sql` — PostgreSQL table, `updated_at` trigger, RLS policy, and Realtime publication setup.

## Cloud Sync & Multi-Device Usage

1. Open `index.html` (or your GitHub Pages deployment) — it connects automatically to the Supabase `tasks` table using the `default` workspace key and syncs changes in real time.
2. On first load, your default 13 study & portfolio tasks will be seeded into Supabase automatically if the workspace is empty.
3. Want a private/separate list or a different Supabase project? Click the **`Supabase Live`** pill in the header to change the **Workspace Key** or update your Supabase URL / Publishable Key.
