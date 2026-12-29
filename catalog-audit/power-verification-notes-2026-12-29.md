# Full catalogue power verification — 2026-12-29

Scope: all published and legacy Jeucons Monthly and Yearly styles, each colour separately. Official Jeucons product-page selectable power options are the source of truth. PDF `20261106 JEUCONS.pdf` is secondary; its ranges are NOT proof of individual selectable powers. Do not generate intervals from a range. Do not alter customer inquiries or orders.

## PDF exceptions requiring official-site comparison
- Cozey series: PDF states 0P only except Black (0–800P ±25). Verify each colour independently.
- Dazz series: PDF states 100–800P (±25); do not assume 0P.
- New Grey: PDF states 100–800P (±25); do not assume 0P.
- Natural Black: PDF states 0–800P (±50).
- Diamond series: PDF states 0–800P (±25).
- Desire series: PDF states 0–1000P (±25).
- Blossom series: PDF notes Grey/Brown (±25); verify exact colours and options.

## Previously recorded website verification
- Allure Brown Monthly: 0, 100, 150, 200, 250, 300, 350, 400, 450, 500 (powers in hundredths of diopter; independently recheck before import).

## Required completion checks
1. Inventory every product/colour/duration in Supabase, including old styles.
2. Match to official product page and capture every selectable power exactly.
3. Cross-check supplier PDF and log discrepancies; do not silently invent options.
4. Upsert product-specific `prescription_powers` without deleting inquiry/order data.
5. Test both left/right selectors and Add to List per product; count unresolved styles.

Status: audit notes only. Not a completed database import or production deployment.
