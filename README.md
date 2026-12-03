# Our Spending Log

A shared spending tracker for Ben and Nat: log each purchase with a category, label, card and who paid, and see a daily report, a weekly total and this month vs. budget. Data lives in Supabase, so both phones see the same entries.

## One-time setup (about 10 minutes)

This uses your **existing** Supabase project. Everything lives in two tables named `spendlog_spends` and `spendlog_settings`, so your other app isn't affected. Don't turn off sign-ups if your other app needs them.

1. **Create the shared login:** in your Supabase project, Authentication → Users → Add user → Create new user.
   - Email: an address you control, e.g. `ourlog@yourdomain.com`. It can be one you'll never check, but it must be unique in this project.
   - Password: `ourlog-` followed by your 4-digit code, e.g. `ourlog-1234`
   - Check "Auto confirm user".
2. **Create the tables:** open `supabase-setup.sql`, replace all 4 copies of `ourlog@example.com` with the email from step 1, then paste it into SQL Editor → New query and click Run.
3. **Fill in `config.js`:** from Project Settings → API, copy the Project URL and the `anon` public key, and add the email from step 1. Commit the change.
4. **Turn on GitHub Pages:** in this repo, Settings → Pages → Source: "Deploy from a branch" → `main`, folder `/ (root)` → Save. After a minute the site will be at `https://bvhart1.github.io/Spending-Log/`.
5. Open the site on both phones, enter the 4-digit code, and use "Add to Home Screen" so it opens like an app.

## How secure is it?

The spending-log tables only accept reads and writes from the shared login's email, so someone who finds the page, including anyone signed in to your other app, can't see or add anything without the code. A 4-digit code has 10,000 possibilities. Supabase rate-limits sign-in attempts, which slows guessing, but a longer code is safer. To change the code, change the user's password in Supabase.

## Budgets and cards

Default monthly budgets come from Budget 2026 (groceries $769.12, eating out $231.96, gas $40). Change them on the page under "Monthly budgets". Cards: Publix Debit, Publix Visa, Apple Card, Space Coast Debit, Community CU Debit, Discover, Cash. Edit the `CARDS` list in `index.html` to add more.
