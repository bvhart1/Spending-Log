-- Our Spending Log: run once in your EXISTING Supabase project
-- (SQL Editor -> New query -> paste -> Run).
-- Tables are prefixed "spendlog_" so they never collide with your other app.

-- 1) BEFORE RUNNING: replace every ourlog@example.com below (4 places)
--    with the email of the shared login you create for the spending log.

create table if not exists public.spendlog_spends (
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
create index if not exists spendlog_spends_month_idx on public.spendlog_spends (month);
create index if not exists spendlog_spends_day_idx on public.spendlog_spends (day);

create table if not exists public.spendlog_settings (
  key text primary key,
  value jsonb not null
);

alter table public.spendlog_spends enable row level security;
alter table public.spendlog_settings enable row level security;

-- Only the shared spending-log login can read or change these tables.
-- Users of your other app, even signed in, cannot see them.
drop policy if exists "spendlog shared login only" on public.spendlog_spends;
create policy "spendlog shared login only" on public.spendlog_spends
  for all to authenticated
  using (lower(auth.jwt() ->> 'email') = lower('ourlog@example.com'))
  with check (lower(auth.jwt() ->> 'email') = lower('ourlog@example.com'));

drop policy if exists "spendlog shared login only" on public.spendlog_settings;
create policy "spendlog shared login only" on public.spendlog_settings
  for all to authenticated
  using (lower(auth.jwt() ->> 'email') = lower('ourlog@example.com'))
  with check (lower(auth.jwt() ->> 'email') = lower('ourlog@example.com'));

-- Live updates between your two phones.
alter publication supabase_realtime add table public.spendlog_spends, public.spendlog_settings;
