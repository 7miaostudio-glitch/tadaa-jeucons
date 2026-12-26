-- Enforce one order per inquiry and create both-eye supplier lines atomically.
create unique index if not exists orders_one_per_inquiry
  on public.orders(inquiry_id) where inquiry_id is not null;

create or replace function public.create_order_from_inquiry(p_inquiry_id uuid)
returns uuid
language plpgsql
security definer
set search_path = pg_catalog, public
as $$
declare
  new_order_id uuid;
  item record;
begin
  if not private.is_admin(auth.uid()) then
    raise exception 'Administrator access required';
  end if;
  if not exists (select 1 from public.inquiries where id = p_inquiry_id) then
    raise exception 'Inquiry not found';
  end if;
  insert into public.orders(inquiry_id, status, remarks)
  values (p_inquiry_id, 'pending', 'Created from customer inquiry.')
  returning id into new_order_id;
  for item in
    select product_id, left_power, right_power, quantity, unit_price_myr
    from public.inquiry_items where inquiry_id = p_inquiry_id
  loop
    insert into public.order_items(order_id, product_id, power, quantity, unit_price_myr)
    values
      (new_order_id, item.product_id, item.left_power, item.quantity, item.unit_price_myr),
      (new_order_id, item.product_id, item.right_power, item.quantity, item.unit_price_myr);
  end loop;
  if not exists (select 1 from public.order_items where order_id = new_order_id) then
    raise exception 'Inquiry has no item lines';
  end if;
  return new_order_id;
end;
$$;
revoke all on function public.create_order_from_inquiry(uuid) from public;
grant execute on function public.create_order_from_inquiry(uuid) to authenticated;
