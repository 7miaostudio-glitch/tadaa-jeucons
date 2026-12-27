-- Public supplier list prices observed from Jeucons' public Store API on 2026-12-27.
-- These are customer-facing reference prices, not wholesale supplier costs.
with price_map(slug, price_myr) as (
values
  ('strawberry-brown', 38.00),
  ('rere-brown', 38.00),
  ('rere-blue', 38.00),
  ('butter-choco', 38.00),
  ('younth-grey', 38.00),
  ('younth-brown', 38.00),
  ('droppie-grey', 38.00),
  ('cleo-grey', 38.00),
  ('cleo-hazel', 38.00),
  ('juicy-grey', 38.00),
  ('juicy-brown', 38.00),
  ('jelly-grey', 38.00),
  ('night-grey', 38.00),
  ('night-brown', 38.00),
  ('rose-violet', 38.00),
  ('rosewood', 38.00),
  ('allure-brown', 15.00),
  ('aster-cafe-choco', 32.00),
  ('aster-grey', 32.00),
  ('atlantis-brown', 15.00),
  ('aurora-grey-green', 32.00),
  ('bloom-grey', 30.00),
  ('bloom-brown', 32.00),
  ('bloom-blue', 32.00),
  ('bobo-black', 32.00),
  ('canna-brown', 32.00),
  ('canna-grey', 32.00),
  ('canna-pink', 32.00),
  ('cherry-baby-brown', 32.00),
  ('cherry-baby-grey', 32.00),
  ('chu-chu-grey', 30.00),
  ('chu-chu-brown', 30.00),
  ('dreamy-grey', 32.00),
  ('dreamy-brown', 32.00),
  ('ellie-brown', 32.00),
  ('ellie-grey', 32.00)
)
update public.products p
set price_myr = m.price_myr,
    source_reference = case
      when coalesce(p.source_reference, '') like '%Jeucons public price feed 2026-12-27%' then p.source_reference
      else concat_ws(' · ', nullif(p.source_reference, ''), 'Jeucons public price feed 2026-12-27')
    end,
    updated_at = now()
from price_map m
where p.slug = m.slug;

select count(*) as products_with_supplier_price_reference
from public.products
where source_reference like '%Jeucons public price feed 2026-12-27%';
