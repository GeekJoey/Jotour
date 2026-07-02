create extension if not exists "pgcrypto";

create table if not exists public.trip_plans (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null default '',
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create or replace function public.set_trip_plans_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists trip_plans_updated_at on public.trip_plans;
create trigger trip_plans_updated_at
before update on public.trip_plans
for each row
execute function public.set_trip_plans_updated_at();

alter table public.trip_plans enable row level security;

drop policy if exists "Public read trip plans" on public.trip_plans;
create policy "Public read trip plans"
on public.trip_plans
for select
using (true);

drop policy if exists "Public insert trip plans" on public.trip_plans;
create policy "Public insert trip plans"
on public.trip_plans
for insert
with check (true);

drop policy if exists "Public update trip plans" on public.trip_plans;
create policy "Public update trip plans"
on public.trip_plans
for update
using (true)
with check (true);
