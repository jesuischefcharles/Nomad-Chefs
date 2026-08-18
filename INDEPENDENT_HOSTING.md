# Independent Cloudflare deployment

This project is ready to run outside ChatGPT Sites on Cloudflare Workers with
the same D1 schema and Stripe payment flow.

## Production resources

1. A Cloudflare Worker named `nomad-chefs`.
2. A D1 database named `nomad-chefs-production`, bound as `DB`.
3. Cloudflare Access protecting `/admin*`, `/api/admin*`,
   `/chef-dashboard*`, `/api/chef*`, and `/api/stripe/connect*`.
4. Worker variables/secrets:
   - `ADMIN_EMAILS`
   - `STRIPE_SECRET_KEY`
   - `STRIPE_WEBHOOK_SECRET`
5. A Stripe webhook pointing to `/api/stripe/webhook` on the production domain.

## Build and deploy

Build with `npm run build`. Copy `wrangler.production.example.jsonc` to
`wrangler.jsonc`, replace the D1 database ID, apply the migrations in
`drizzle/`, and deploy the Worker.

The source accepts both the ChatGPT Sites identity header and Cloudflare
Access's authenticated-email header. This lets the current hosted version
continue working while the independent deployment is tested.

## Required launch checks

- Confirm both administrator emails can reach `/admin`.
- Confirm an unauthorized email receives a 403 from `/api/admin`.
- Complete a Stripe test-mode chef onboarding.
- Complete a test Checkout payment and verify the booking becomes confirmed.
- Test a refund and connected-account recovery workflow.
- Replace Stripe test secrets with live secrets only after all checks pass.
