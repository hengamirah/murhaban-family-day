-- Murhaban Family Day: run this once in Supabase (SQL Editor > New query > Run).
-- One table holds everything: families, dates, places, notes and likes.

create table if not exists public.fd_items (
  col        text        not null,
  id         text        not null,
  data       jsonb       not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (col, id)
);

alter table public.fd_items replica identity full;
alter table public.fd_items enable row level security;

-- Anyone with the page link can read and edit. Only these six lists are allowed,
-- and each entry is capped at 20 KB so nobody can fill the database.
drop policy if exists "fd read"   on public.fd_items;
drop policy if exists "fd insert" on public.fd_items;
drop policy if exists "fd update" on public.fd_items;
drop policy if exists "fd delete" on public.fd_items;

create policy "fd read" on public.fd_items
  for select to anon, authenticated using (true);

create policy "fd insert" on public.fd_items
  for insert to anon, authenticated
  with check (col in ('families','locations','notes','likes','dates','datelikes')
              and pg_column_size(data) < 20000 and length(id) < 80);

create policy "fd update" on public.fd_items
  for update to anon, authenticated using (true)
  with check (col in ('families','locations','notes','likes','dates','datelikes')
              and pg_column_size(data) < 20000);

create policy "fd delete" on public.fd_items
  for delete to anon, authenticated using (true);

-- Live updates: everyone sees changes without refreshing.
do $$ begin
  alter publication supabase_realtime add table public.fd_items;
exception when duplicate_object then null; end $$;
