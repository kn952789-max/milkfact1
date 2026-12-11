-- MK Business Manager : Supabase database setup
-- Supabase Dashboard > SQL Editor > New query > paste all > Run

create table if not exists public.user_app_state (
  user_id     uuid not null references auth.users(id) on delete cascade,
  storage_key text not null,
  value       text,
  deleted     boolean not null default false,
  updated_at  timestamptz not null default now(),
  primary key (user_id, storage_key)
);

-- Security: each user can see/change ONLY their own rows
alter table public.user_app_state enable row level security;

drop policy if exists "own select" on public.user_app_state;
drop policy if exists "own insert" on public.user_app_state;
drop policy if exists "own update" on public.user_app_state;
drop policy if exists "own delete" on public.user_app_state;

create policy "own select" on public.user_app_state for select to authenticated using (auth.uid() = user_id);
create policy "own insert" on public.user_app_state for insert to authenticated with check (auth.uid() = user_id);
create policy "own update" on public.user_app_state for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own delete" on public.user_app_state for delete to authenticated using (auth.uid() = user_id);

-- Real-time sync (laptop <-> mobile)
do $$
begin
  alter publication supabase_realtime add table public.user_app_state;
exception when duplicate_object then null;
end $$;
