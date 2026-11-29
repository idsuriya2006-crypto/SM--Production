-- Run this SQL in Supabase SQL Editor.
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null check (category in (
    'Free Locomotives','Free Coaches','Free Routes','Free Sounds',
    'Payware Locomotives','Payware Coaches','Payware Routes','Payware Sounds'
  )),
  price_label text not null default 'Contact for price',
  description text default '',
  image_url text,
  download_url text,
  published boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.admin_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  username text unique not null,
  is_admin boolean not null default false,
  created_at timestamptz not null default now()
);

alter table public.products enable row level security;
alter table public.admin_profiles enable row level security;

-- Everyone can view published products.
create policy "Public can view published products"
on public.products for select to anon, authenticated
using (published = true);

-- Admin-only product changes.
create policy "Admins can manage products"
on public.products for all to authenticated
using (exists(select 1 from public.admin_profiles a where a.user_id=auth.uid() and a.is_admin))
with check (exists(select 1 from public.admin_profiles a where a.user_id=auth.uid() and a.is_admin));

-- A signed-in user can read only their own admin profile.
create policy "Admins can read own profile"
on public.admin_profiles for select to authenticated
using (user_id=auth.uid());

-- Username-to-email mapping is only accessible to the Edge Function using service role.
-- Do not create a public SELECT policy on auth.users or admin_profiles.
