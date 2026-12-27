# Tadaa Jeucons

Independent, mobile-first contact lens browsing and inquiry app for Amanda’s Jeucons agent business. Customer catalogue entries were transcribed from the 6 November 2026 supplier PDF. The app does not display supplier inventory or costs. Prices and exact powers are marked for confirmation because the source materials did not verify them. Product photos are withheld until reuse permission is confirmed.

## Live app

- Customer catalogue: https://tadaa-jeucons.pages.dev/
- Admin dashboard: https://tadaa-jeucons.pages.dev/admin.html
- Admin access uses Supabase Auth and database-level Row Level Security. An administrator must first sign in with their own Supabase Auth account and be explicitly added to `public.admin_users` by the project owner.

## Deployment

Cloudflare Pages deploys the repository root from the `main` branch with no build command. Supabase migrations are in `supabase/migrations/`, including a transactional inquiry submission function. The browser config contains only the public Supabase publishable key; private operations rely on RLS.

## Current limitations

Supplier prices and live inventory are not in the source catalogue. Image reuse permission has not been confirmed. The admin UI supports product editing, archive/delete, manual inventory updates, product CSV import/export, inventory CSV import, inquiry management and supplier list copy. Product images require an explicit reuse-permission checkbox. No automatic supplier sync or online payment is enabled. Order creation is available from inquiries; standalone manual order creation and item editing remain future admin work. Collection create, edit, archive/restore and delete are available in the admin dashboard.
