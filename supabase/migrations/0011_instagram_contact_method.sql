alter table public.inquiries
  drop constraint if exists inquiries_contact_method_check;

alter table public.inquiries
  add constraint inquiries_contact_method_check
  check (contact_method in ('whatsapp','wechat','instagram','email','other'));
