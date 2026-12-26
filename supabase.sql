-- Execute uma vez no SQL Editor do projeto Supabase.
create table if not exists public.replog_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  snapshot jsonb not null,
  revision bigint not null default 1 check (revision > 0),
  updated_at timestamptz not null default now()
);
alter table public.replog_data enable row level security;
revoke all on public.replog_data from anon, authenticated;
grant select, insert, update on public.replog_data to authenticated;
drop policy if exists replog_select_own on public.replog_data;
drop policy if exists replog_insert_own on public.replog_data;
drop policy if exists replog_update_own on public.replog_data;
create policy replog_select_own on public.replog_data for select to authenticated using ((select auth.uid()) = user_id);
create policy replog_insert_own on public.replog_data for insert to authenticated with check ((select auth.uid()) = user_id);
create policy replog_update_own on public.replog_data for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
