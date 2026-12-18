-- Run this whole script in Supabase Dashboard > SQL Editor > New query.
create table if not exists public.parcels (
  id uuid primary key default gen_random_uuid(),
  tracking_number text not null unique,
  customer_name text not null,
  phone text,
  courier text not null default 'Other',
  received_date date not null default current_date,
  notes text,
  status text not null default 'pending' check (status in ('pending','collected')),
  collected_at timestamptz,
  created_at timestamptz not null default now()
);

alter table public.parcels enable row level security;

-- Only signed-in staff can view or manage parcels.
drop policy if exists "Staff can read parcels" on public.parcels;
create policy "Staff can read parcels" on public.parcels
for select to authenticated using (true);

drop policy if exists "Staff can add parcels" on public.parcels;
create policy "Staff can add parcels" on public.parcels
for insert to authenticated with check (true);

drop policy if exists "Staff can update parcels" on public.parcels;
create policy "Staff can update parcels" on public.parcels
for update to authenticated using (true) with check (true);

-- No delete policy is provided, so staff cannot delete parcel history from the app.
