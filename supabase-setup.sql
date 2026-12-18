-- Bedmond Premier Store Parcel Desk
-- Safe to run in Supabase SQL Editor. It creates the table or upgrades the previous version.
create extension if not exists pgcrypto;
create sequence if not exists public.parcel_reference_seq;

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

-- Add the store-generated reference field to an existing installation too.
alter table public.parcels add column if not exists parcel_number text;
update public.parcels
set parcel_number = 'BPS-' || lpad(nextval('public.parcel_reference_seq')::text, 6, '0')
where parcel_number is null;
select setval('public.parcel_reference_seq', coalesce(max(substring(parcel_number from 5)::bigint), 1), max(substring(parcel_number from 5)::bigint) is not null)
from public.parcels where parcel_number ~ '^BPS-[0-9]+$';
alter table public.parcels alter column parcel_number set default ('BPS-' || lpad(nextval('public.parcel_reference_seq')::text, 6, '0'));
alter table public.parcels alter column parcel_number set not null;
create unique index if not exists parcels_parcel_number_unique on public.parcels(parcel_number);

alter table public.parcels enable row level security;
drop policy if exists "Staff can read parcels" on public.parcels;
create policy "Staff can read parcels" on public.parcels for select to authenticated using (true);
drop policy if exists "Staff can add parcels" on public.parcels;
create policy "Staff can add parcels" on public.parcels for insert to authenticated with check (true);
drop policy if exists "Staff can update parcels" on public.parcels;
create policy "Staff can update parcels" on public.parcels for update to authenticated using (true) with check (true);

grant usage on schema public to authenticated;
grant select, insert, update on public.parcels to authenticated;
grant usage, select on sequence public.parcel_reference_seq to authenticated;
