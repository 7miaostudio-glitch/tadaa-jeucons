-- Tadaa Jeucons V1 schema. Run in a NEW Supabase project only.
create extension if not exists pgcrypto;
create schema if not exists private;

create table public.collections (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  slug text not null unique,
  description text,
  archived_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.products (
  id uuid primary key default gen_random_uuid(),
  collection_id uuid references public.collections(id) on delete set null,
  name text not null,
  slug text not null unique,
  colour text,
  wearing_duration text,
  diameter_mm numeric(4,2),
  base_curve_mm numeric(4,2),
  water_content_percent numeric(5,2),
  price_myr numeric(8,2) not null check (price_myr >= 0),
  description text,
  is_published boolean not null default false,
  archived_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.product_images (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  storage_path text not null unique,
  image_kind text not null check (image_kind in ('model','eye_closeup','product')),
  alt_text text not null,
  sort_order integer not null default 0,
  created_at timestamptz not null default now()
);

create table public.prescription_powers (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  diopter numeric(4,2) not null check (diopter between -20 and 0),
  is_available boolean not null default false,
  unique(product_id, diopter)
);

create table public.supplier_inventory (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  diopter numeric(4,2) not null check (diopter between -20 and 0),
  quantity integer not null default 0 check (quantity >= 0),
  supplier_cost_myr numeric(8,2) check (supplier_cost_myr >= 0),
  updated_at timestamptz not null default now(),
  updated_by uuid references auth.users(id),
  unique(product_id, diopter)
);

create table public.inquiries (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null check (length(customer_name) between 1 and 120),
  contact_method text not null check (contact_method in ('whatsapp','wechat','email','other')),
  contact_value text not null check (length(contact_value) between 1 and 180),
  remarks text,
  status text not null default 'new' check (status in ('new','contacted','converted','closed')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.inquiry_items (
  id uuid primary key default gen_random_uuid(),
  inquiry_id uuid not null references public.inquiries(id) on delete cascade,
  product_id uuid not null references public.products(id) on delete restrict,
  left_power numeric(4,2) not null check (left_power between -20 and 0),
  right_power numeric(4,2) not null check (right_power between -20 and 0),
  quantity integer not null check (quantity between 1 and 99),
  unit_price_myr numeric(8,2) not null check (unit_price_myr >= 0),
  created_at timestamptz not null default now()
);

create table public.orders (
  id uuid primary key default gen_random_uuid(),
  inquiry_id uuid references public.inquiries(id) on delete set null,
  status text not null default 'pending' check (status in ('pending','supplier_ordered','ready','fulfilled','cancelled')),
  remarks text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  product_id uuid not null references public.products(id) on delete restrict,
  power numeric(4,2) not null check (power between -20 and 0),
  quantity integer not null check (quantity between 1 and 999),
  unit_price_myr numeric(8,2) not null check (unit_price_myr >= 0),
  supplier_cost_myr numeric(8,2) check (supplier_cost_myr >= 0)
);

create table public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create or replace function private.is_admin(uid uuid default auth.uid())
returns boolean language sql stable security definer set search_path = '' as $$
  select exists(select 1 from public.admin_users a where a.user_id = uid)
$$;
revoke all on function private.is_admin(uuid) from public;
grant usage on schema private to anon, authenticated;
grant execute on function private.is_admin(uuid) to anon, authenticated;

alter table public.collections enable row level security;
alter table public.products enable row level security;
alter table public.product_images enable row level security;
alter table public.prescription_powers enable row level security;
alter table public.supplier_inventory enable row level security;
alter table public.inquiries enable row level security;
alter table public.inquiry_items enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;
alter table public.admin_users enable row level security;

create policy "Published collections are public" on public.collections for select to anon, authenticated
  using (archived_at is null and exists(select 1 from public.products p where p.collection_id = id and p.is_published and p.archived_at is null));
create policy "Admins manage collections" on public.collections for all to authenticated using (private.is_admin()) with check (private.is_admin());
create policy "Published products are public" on public.products for select to anon, authenticated
  using (is_published and archived_at is null);
create policy "Admins manage products" on public.products for all to authenticated using (private.is_admin()) with check (private.is_admin());
create policy "Published product images are public" on public.product_images for select to anon, authenticated
  using (exists(select 1 from public.products p where p.id = product_id and p.is_published and p.archived_at is null));
create policy "Admins manage product images" on public.product_images for all to authenticated using (private.is_admin()) with check (private.is_admin());
create policy "Published powers are public" on public.prescription_powers for select to anon, authenticated
  using (is_available and exists(select 1 from public.products p where p.id = product_id and p.is_published and p.archived_at is null));
create policy "Admins manage powers" on public.prescription_powers for all to authenticated using (private.is_admin()) with check (private.is_admin());
create policy "Admins manage supplier inventory" on public.supplier_inventory for all to authenticated using (private.is_admin()) with check (private.is_admin());
create policy "Customers may submit inquiries" on public.inquiries for insert to anon, authenticated with check (status = 'new');
create policy "Admins manage inquiries" on public.inquiries for all to authenticated using (private.is_admin()) with check (private.is_admin());
create policy "Customers may submit inquiry items" on public.inquiry_items for insert to anon, authenticated
  with check (exists(select 1 from public.products p where p.id = product_id and p.is_published and p.archived_at is null));
create policy "Admins manage inquiry items" on public.inquiry_items for all to authenticated using (private.is_admin()) with check (private.is_admin());
create policy "Admins manage orders" on public.orders for all to authenticated using (private.is_admin()) with check (private.is_admin());
create policy "Admins manage order items" on public.order_items for all to authenticated using (private.is_admin()) with check (private.is_admin());
create policy "Admins may view own admin membership" on public.admin_users for select to authenticated using (user_id = auth.uid() and private.is_admin());

-- Customers may not read inquiry rows or mutate submitted inquiry data. Admin membership
-- has no client-side insert/update policy; initial owner must be added by the Supabase
-- project owner via SQL editor after the first admin account signs up.
grant select on public.collections, public.products, public.product_images, public.prescription_powers to anon, authenticated;
grant insert on public.inquiries, public.inquiry_items to anon, authenticated;
grant select, insert, update, delete on public.collections, public.products, public.product_images, public.prescription_powers, public.supplier_inventory, public.inquiries, public.inquiry_items, public.orders, public.order_items, public.admin_users to authenticated;
grant usage, select on all sequences in schema public to anon, authenticated;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('product-images', 'product-images', true, 8388608, array['image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;
create policy "Published product images can be read" on storage.objects for select to anon, authenticated
  using (bucket_id = 'product-images');
create policy "Admins upload product images" on storage.objects for insert to authenticated
  with check (bucket_id = 'product-images' and private.is_admin());
create policy "Admins update product images" on storage.objects for update to authenticated
  using (bucket_id = 'product-images' and private.is_admin()) with check (bucket_id = 'product-images' and private.is_admin());
create policy "Admins delete product images" on storage.objects for delete to authenticated
  using (bucket_id = 'product-images' and private.is_admin());
