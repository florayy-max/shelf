-- Shelf: run this once in Supabase > SQL Editor.
-- Before running, change the email on the LAST line to your own.

-- Who belongs to the household
create table if not exists public.members (
  email text primary key
);

-- The shared shelf
create table if not exists public.items (
  id text primary key,
  name text not null,
  qty numeric not null default 0,
  unit text not null default '',
  location text not null default 'other',
  expiry text not null default '',
  low_at numeric not null default 0,
  expiry_estimated boolean not null default false,
  updated_at timestamptz not null default now(),
  updated_by text
);

-- Lock both tables: only signed-in household members get in
alter table public.members enable row level security;
alter table public.items enable row level security;

create or replace function public.is_member() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.members
    where lower(email) = lower(auth.jwt() ->> 'email')
  );
$$;

drop policy if exists "see own membership" on public.members;
create policy "see own membership" on public.members
  for select to authenticated
  using (lower(email) = lower(auth.jwt() ->> 'email'));

drop policy if exists "members use the shelf" on public.items;
create policy "members use the shelf" on public.items
  for all to authenticated
  using (public.is_member())
  with check (public.is_member());

grant select on public.members to authenticated;
grant select, insert, update, delete on public.items to authenticated;

-- Live updates between phones
do $$ begin
  alter publication supabase_realtime add table public.items;
exception when duplicate_object then null; end $$;

-- Add yourself (change this email!)
insert into public.members (email) values ('your-email@example.com')
on conflict do nothing;
