-- Run this once in Supabase: SQL Editor → New query → paste → Run.

create table if not exists public.spends (
  id uuid primary key default gen_random_uuid(),
  amt numeric(10,2) not null check (amt > 0 and amt < 100000),
  cat text not null,
  note text default '' check (char_length(note) <= 80),
  card text,
  who text,
  day date not null,
  month text not null,
  ts bigint,
  created_at timestamptz default now()
);
create index if not exists spends_month_idx on public.spends (month);
create index if not exists spends_day_idx on public.spends (day);

create table if not exists public.settings (
  key text primary key,
  value jsonb not null
);

-- Only the signed-in shared account can read or change data.
alter table public.spends enable row level security;
alter table public.settings enable row level security;

drop policy if exists "shared account only" on public.spends;
create policy "shared account only" on public.spends
  for all to authenticated using (true) with check (true);

drop policy if exists "shared account only" on public.settings;
create policy "shared account only" on public.settings
  for all to authenticated using (true) with check (true);

-- Live updates between your two phones.
alter publication supabase_realtime add table public.spends, public.settings;
