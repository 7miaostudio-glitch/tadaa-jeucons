-- Display source-verified catalogue facts, leaving unsourced price and powers unset.
alter table public.inquiry_items alter column unit_price_myr drop not null;
update public.products set is_published=true, updated_at=now()
where source_reference like '2026-11-06 JEUCONS.pdf%';
