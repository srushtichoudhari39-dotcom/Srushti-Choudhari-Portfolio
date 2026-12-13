# Srushti Choudhari — Portfolio

Multi-page dark-lavender portfolio with Google OAuth admin dashboard.

## Setup
1. Create a Supabase project at https://supabase.com/.
2. Run `supabase/setup.sql` in the Supabase SQL Editor.
3. Copy the Project URL and public anon/publishable key from Project Settings > API into `js/config.js`. Never use the service_role key in frontend code.
4. Enable Google in Supabase Authentication > Providers > Google. Create a Google OAuth Web application in Google Cloud Console. Add the callback URL shown by Supabase (usually `https://PROJECTREF.supabase.co/auth/v1/callback`) to Google's authorised redirect URIs, then paste the Google client ID and secret into Supabase.
5. In Supabase Authentication > URL Configuration, set Site URL to your Vercel domain and add `https://YOUR-VERCEL-DOMAIN/admin/dashboard.html` and `http://localhost:3000/admin/dashboard.html` to allowed redirect URLs.
6. Preview with VS Code Live Server or `python -m http.server 3000`.
7. Push this folder to GitHub and import it in Vercel. Framework preset: Other; build command blank; output directory `.`.
8. Open `/admin/login.html`, sign in once with Google. In Supabase Authentication > Users, copy your user UUID. Run `insert into public.admins(user_id) values('YOUR-UUID');` in SQL Editor. Reload dashboard. Only allowlisted accounts can edit.
9. Add the deployed dashboard URL to Supabase redirect allowlist.

## Features
Seven public pages, private Google login, admin dashboard, profile image upload, project screenshots, certificates as images/PDFs, skills, education, contact links and resume PDF. Public assets are publicly viewable. Upload only content you are comfortable publishing. RLS policies restrict database and storage writes to admin allowlist. Content updates do not require redeployment; code changes do.

## Current starter limitations
Dashboard supports adding/deleting projects, certificates and skills, updating profile and education, and setting contact links/resume. It does not yet support editing existing project/certificate records or deleting orphaned uploaded files.
