-- Accept customer inquiry powers only when the administrator has verified that exact option.
create or replace function public.submit_inquiry(
  p_customer_name text,
  p_contact_method text,
  p_contact_value text,
  p_remarks text,
  p_items jsonb
) returns uuid
language plpgsql
security definer
set search_path = pg_catalog, public
as $$
declare
  new_inquiry_id uuid;
  item jsonb;
  product_price numeric(8,2);
  item_product_id uuid;
  item_left numeric(4,2);
  item_right numeric(4,2);
  item_quantity integer;
begin
  if length(trim(coalesce(p_customer_name, ''))) not between 1 and 120 then
    raise exception 'Invalid customer name';
  end if;
  if p_contact_method not in ('whatsapp', 'wechat', 'email', 'other') then
    raise exception 'Invalid contact method';
  end if;
  if length(trim(coalesce(p_contact_value, ''))) not between 1 and 180 then
    raise exception 'Invalid contact details';
  end if;
  if jsonb_typeof(p_items) <> 'array' or jsonb_array_length(p_items) not between 1 and 50 then
    raise exception 'Invalid inquiry items';
  end if;

  insert into public.inquiries(customer_name, contact_method, contact_value, remarks)
  values (trim(p_customer_name), p_contact_method, trim(p_contact_value), nullif(trim(coalesce(p_remarks, '')), ''))
  returning id into new_inquiry_id;

  for item in select value from jsonb_array_elements(p_items) loop
    item_product_id := (item->>'product_id')::uuid;
    item_left := (item->>'left_power')::numeric(4,2);
    item_right := (item->>'right_power')::numeric(4,2);
    item_quantity := (item->>'quantity')::integer;
    if item_left not between -20 and 0 or item_right not between -20 and 0 or item_quantity not between 1 and 99 then
      raise exception 'Invalid power or quantity';
    end if;
    select p.price_myr into product_price
      from public.products p
      where p.id = item_product_id and p.is_published and p.archived_at is null;
    if not found then raise exception 'Product is not available'; end if;
    if not exists (
      select 1 from public.prescription_powers pp
      where pp.product_id = item_product_id and pp.diopter = item_left and pp.is_available
    ) or not exists (
      select 1 from public.prescription_powers pp
      where pp.product_id = item_product_id and pp.diopter = item_right and pp.is_available
    ) then
      raise exception 'Power option is not verified for this product';
    end if;
    insert into public.inquiry_items(inquiry_id, product_id, left_power, right_power, quantity, unit_price_myr)
    values (new_inquiry_id, item_product_id, item_left, item_right, item_quantity, product_price);
  end loop;
  return new_inquiry_id;
end;
$$;
revoke all on function public.submit_inquiry(text, text, text, text, jsonb) from public;
grant execute on function public.submit_inquiry(text, text, text, text, jsonb) to anon, authenticated;
