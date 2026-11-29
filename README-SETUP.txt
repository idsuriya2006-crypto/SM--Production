# SM PRODUCTION — Online MSTS Store

This is a starter website for a free-hosted static storefront with Supabase authentication and database.

## Features
- Public product catalogue with 8 MSTS categories
- Admin sign-in using **email + password OR username + password**
- Admin product add/edit/delete stored in Supabase
- Admin account creation from the dashboard
- WhatsApp order links
- Free static hosting on Cloudflare Pages

## Important
The site is not live just because these files exist. You must create your own Supabase project and Cloudflare Pages site, then add the project settings below. Do not send anyone your passwords, Supabase service-role key, or account recovery codes.

## 1. Create the database
1. Create a Supabase account and a new project.
2. Open **SQL Editor** in Supabase.
3. Paste and run `supabase/schema.sql`.
4. In Supabase project settings, copy the Project URL and the **anon/public** key.

## 2. Configure the website
Open `index.html` and replace:
- `PASTE_SUPABASE_PROJECT_URL_HERE`
- `PASTE_SUPABASE_ANON_KEY_HERE`

Check `WHATSAPP_NUMBER` is your country code + number, digits only. The default is India +91 and the number supplied for this store.

## 3. Deploy the Edge Functions
Install the Supabase CLI on a computer, sign in, link your project, and deploy:
```bash
supabase login
supabase link --project-ref YOUR_PROJECT_REF
supabase functions deploy username-login
supabase functions deploy create-admin
```
The project URL, anon key, and service role key are supplied to deployed Supabase functions by the Supabase environment. If your project does not have the default secrets, set them using the Supabase Dashboard or CLI. **Never put the service-role key in `index.html`.**

## 4. Create the first owner/admin
For the first admin only:
1. In Supabase Dashboard → Authentication → Users, create a user with your email and a strong password. Confirm the email if required.
2. Copy that user's UUID.
3. In SQL Editor, run the following after replacing the values:
```sql
insert into public.admin_profiles(user_id, username, is_admin)
values ('PASTE_AUTH_USER_UUID', 'yourusername', true);
```
After signing in, use the dashboard's **Add another admin** form to create additional admins. Give each admin their own account; do not share passwords.

## 5. Publish free on Cloudflare Pages
1. Create a Cloudflare account.
2. Open Workers & Pages → Create → Pages → Upload assets (Direct Upload).
3. Upload `index.html` as the site entry file. Cloudflare Pages free plan availability/limits may change.
4. Cloudflare gives you a free `*.pages.dev` address.

For later code updates, upload the updated site files again. Normal product and category edits happen inside the Admin Dashboard and are saved online, so they do not require code edits.

## 6. WhatsApp ordering
Customers click Order and a WhatsApp message opens with the product name. You confirm availability and payment with the customer. This starter does not collect card/UPI payments or automatically deliver files.

## Security notes
- Admin functions are protected by Supabase authentication and admin role checks.
- Use strong, unique passwords and enable MFA on the Supabase and Cloudflare accounts.
- Do not sell or distribute MSTS files unless you own them or have permission.
- Product image/download fields accept URLs. Upload assets to a service you are allowed to use and paste the resulting public URL.
- Free tiers have limits and can change; large downloads/storage may require paid services.
