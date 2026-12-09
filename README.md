# Murhaban Family Day

A shared planner for the family day: register your family, mark the dates you can't make, suggest dates and places. The welcome page shows a 3D garden party where everyone registered walks around.

The page is hosted on GitHub Pages and the shared data lives in Supabase. Anyone with the link can view and edit, so only share it in the family group.

## One-time setup

1. Create a free project at supabase.com.
2. In the project, open **SQL Editor**, paste in `supabase-setup.sql`, and click **Run**.
3. Open **Project Settings > API** and copy the **Project URL** and the **anon public** key.
4. Paste both into `index.html`, near the top of the scripts (`SUPABASE_URL` and `SUPABASE_KEY`), then commit and push.

The anon key is meant to be public. The SQL policies limit what it can change.

## Files

- `index.html`: the whole page
- `supabase-setup.sql`: creates the one table (`fd_items`) and its access rules
