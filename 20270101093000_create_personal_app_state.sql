create table if not exists public.personal_app_state (
  user_id uuid primary key references auth.users (id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.personal_app_state enable row level security;

drop policy if exists personal_app_state_owner_all on public.personal_app_state;
create policy personal_app_state_owner_all
  on public.personal_app_state
  for all
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

revoke all on public.personal_app_state from anon, public;
grant select, insert, update, delete on public.personal_app_state to authenticated;
