-- The supplier catalogue provides ranges/specifications, not retail prices or live stock.
alter table public.products alter column price_myr drop not null;
alter table public.products add column if not exists power_range_text text;
alter table public.products add column if not exists source_reference text;
alter table public.products add column if not exists image_reuse_confirmed boolean not null default false;
