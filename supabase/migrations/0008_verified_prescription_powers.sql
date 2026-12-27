-- Track a source for each supported power and seed only explicit step sets from the supplier PDF.
alter table public.prescription_powers
  add column if not exists source_reference text,
  add column if not exists updated_at timestamptz not null default now();

with parsed as (
  select
    p.id as product_id,
    p.source_reference,
    m[1]::integer as min_power,
    m[2]::integer as max_power,
    case
      when p.power_range_text ilike '%50 steps%' then 50
      when p.power_range_text like '%±25%' then 25
    end as step_units
  from public.products p
  cross join lateral regexp_match(p.power_range_text, '([0-9]+)[^0-9]+([0-9]+)') as m
  where p.power_range_text ilike '%50 steps%'
     or p.power_range_text like '%±25%'
)
insert into public.prescription_powers(product_id, diopter, is_available, source_reference)
select
  p.product_id,
  (-series.power_units / 100.0)::numeric(4,2),
  true,
  p.source_reference
from parsed p
cross join lateral generate_series(p.min_power, p.max_power, p.step_units) as series(power_units)
on conflict (product_id, diopter) do nothing;
