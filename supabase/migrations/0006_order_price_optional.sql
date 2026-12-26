-- Final selling price may remain unknown until the agent confirms supplier pricing.
alter table public.order_items alter column unit_price_myr drop not null;
