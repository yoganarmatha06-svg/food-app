-- Run this in Supabase Dashboard -> SQL Editor to create all Hungry Red tables.

create table if not exists public.categories (
  id text primary key,
  title text not null,
  image_url text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.banners (
  id text primary key,
  title text not null,
  subtitle text not null,
  badge_text text not null,
  promo_code text not null,
  image_url text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.delivery_locations (
  id text primary key,
  label text not null,
  address text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.restaurants (
  id text primary key,
  name text not null,
  image_url text not null,
  rating double precision not null default 4.5,
  review_count integer not null default 1,
  delivery_time text not null,
  cuisine text not null,
  delivery_info text not null,
  discount_tag text,
  distance text not null,
  is_promoted boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.food_items (
  id text primary key,
  name text not null,
  image_url text not null,
  price double precision not null,
  original_price double precision,
  rating double precision not null default 4.6,
  review_count_label text,
  badge_label text,
  category text not null,
  restaurant_name text not null,
  description text not null,
  is_veg boolean not null default true,
  is_trending boolean not null default false,
  is_recommended boolean not null default true,
  is_special boolean not null default false,
  prep_time text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.orders (
  id text primary key,
  customer_name text not null,
  customer_phone text not null,
  address text not null,
  restaurant_name text not null,
  items_summary text not null,
  total_amount double precision not null,
  payment_method text not null default 'COD',
  status text not null default 'Pending',
  created_at timestamptz not null default now()
);

alter table public.orders
  add column if not exists payment_method text not null default 'COD';

create table if not exists public.contact_inquiries (
  id text primary key,
  reference_id text not null,
  name text not null,
  email text not null,
  phone text not null default '',
  subject text not null,
  message text not null,
  status text not null default 'New',
  created_at timestamptz not null default now()
);

-- ============================================================================
-- Permissions (GRANTs for Supabase Data API roles)
-- ============================================================================
grant usage on schema public to anon, authenticated, service_role;

grant select on public.categories to anon, authenticated;
grant select on public.banners to anon, authenticated;
grant select on public.delivery_locations to anon, authenticated;
grant select on public.restaurants to anon, authenticated;
grant select on public.food_items to anon, authenticated;

grant all on public.categories to service_role;
grant all on public.banners to service_role;
grant all on public.delivery_locations to service_role;
grant all on public.restaurants to service_role;
grant all on public.food_items to service_role;
grant all on public.orders to service_role;
grant all on public.contact_inquiries to service_role;

-- ============================================================================
-- Row Level Security (RLS)
-- ============================================================================
-- Enable RLS on every table so Supabase Data API never exposes unprotected tables.
-- Note: The Next.js backend uses SUPABASE_SERVICE_ROLE_KEY, which bypasses RLS.

alter table public.categories enable row level security;
alter table public.banners enable row level security;
alter table public.delivery_locations enable row level security;
alter table public.restaurants enable row level security;
alter table public.food_items enable row level security;
alter table public.orders enable row level security;
alter table public.contact_inquiries enable row level security;

-- Public read-only policies for catalog tables (anon & authenticated can SELECT only)
drop policy if exists "Public read categories" on public.categories;
create policy "Public read categories"
  on public.categories
  for select
  to anon, authenticated
  using (true);

drop policy if exists "Public read banners" on public.banners;
create policy "Public read banners"
  on public.banners
  for select
  to anon, authenticated
  using (true);

drop policy if exists "Public read delivery_locations" on public.delivery_locations;
create policy "Public read delivery_locations"
  on public.delivery_locations
  for select
  to anon, authenticated
  using (true);

drop policy if exists "Public read restaurants" on public.restaurants;
create policy "Public read restaurants"
  on public.restaurants
  for select
  to anon, authenticated
  using (true);

drop policy if exists "Public read food_items" on public.food_items;
create policy "Public read food_items"
  on public.food_items
  for select
  to anon, authenticated
  using (true);

-- Private PII tables (orders, contact_inquiries):
-- Intentionally no anon/authenticated policies; accessible only via backend service_role.

