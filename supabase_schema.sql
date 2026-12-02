-- Supabase Schema for Study & Portfolio Live Task Tracker
-- Run this entire script once in your Supabase Dashboard -> SQL Editor.

-- 1. Tasks table
create table if not exists public.tasks (
  id text not null,
  workspace_key text not null default 'default',
  category text not null,
  title text not null,
  details text not null default '',
  completed boolean not null default false,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (workspace_key, id)
);

create index if not exists tasks_workspace_sort_idx
  on public.tasks (workspace_key, sort_order, created_at);

-- 2. Automatic updated_at timestamp trigger
create or replace function public.set_tasks_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists trg_tasks_updated_at on public.tasks;
create trigger trg_tasks_updated_at
  before update on public.tasks
  for each row
  execute function public.set_tasks_updated_at();

-- 3. Row Level Security (RLS)
-- NOTE: This policy allows anonymous read/write access for a personal single-user tracker.
-- If you later add multi-user authentication, replace this with auth.uid() policies.
alter table public.tasks enable row level security;

drop policy if exists "Allow public access to tasks" on public.tasks;
create policy "Allow public access to tasks"
  on public.tasks
  for all
  to anon, authenticated
  using (true)
  with check (true);

-- 4. Enable Supabase Realtime for live cross-device updates
do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'tasks'
  ) then
    alter publication supabase_realtime add table public.tasks;
  end if;
end $$;
