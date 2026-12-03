# Our Spending Log

A shared spending tracker for Ben and Nat: log each purchase with a category, label, card and who paid, and see a daily report, a weekly total and this month vs. budget. Data lives in Supabase, so both phones see the same entries.

## One-time setup (about 10 minutes)

1. **Create a Supabase project** at supabase.com (the free plan is fine).
2. **Create the tables:** in the project, open SQL Editor → New query, paste everything in `supabase-setup.sql`, and click Run.
3. **Turn off public sign-ups** (important): Authentication → Sign In / Providers → turn off "Allow new users to sign up". Otherwise anyone who finds the page could create their own login.
4. **Create your shared login:** Authentication → Users → Add user → Create new user.
   - Email: any address you control, e.g. `ourlog@yourdomain.com`
   - Password: `ourlog-` followed by your 4-digit code, e.g. `ourlog-1234`
   - Check "Auto confirm user".
5. **Fill in `config.js`:** from Project Settings → API, copy the Project URL and the `anon` public key, and add the email from step 4. Commit the change.
6. **Put it online** (pick one):
   - **Netlify or Cloudflare Pages** (free, works with a private repo): connect this repo, no build command, publish directory `/`.
   - **GitHub Pages**: Settings → Pages → deploy from `main`. On a free GitHub plan this needs the repo to be public.
7. Open the site on both phones, enter the 4-digit code, and use "Add to Home Screen" so it opens like an app.

## How secure is it?

The database only accepts reads and writes from the shared login, so someone who finds the page can't see or add anything without the code. A 4-digit code has 10,000 possibilities. Supabase rate-limits sign-in attempts, which slows guessing, but a longer code is safer. To change the code, change the user's password in Supabase.

## Budgets and cards

Default monthly budgets come from Budget 2026 (groceries $769.12, eating out $231.96, gas $40). Change them on the page under "Monthly budgets". Cards: Publix Debit, Publix Visa, Apple Card, Space Coast Debit, Community CU Debit, Discover, Cash. Edit the `CARDS` list in `index.html` to add more.
