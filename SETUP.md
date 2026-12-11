# MK Business Manager - Setup (no backend server needed)

This project is only a frontend (index.html). Supabase = database + login. Netlify = hosting.

## A. Supabase database
1. supabase.com > your project (URL already inside index.html).
2. Left menu > SQL Editor > New query > paste supabase.sql > Run. "Success" varanum.
3. Authentication > Sign In / Providers > Email ON. (Easy testing: "Confirm email" OFF)
4. Database > Publications > supabase_realtime la user_app_state table ON-a irukkanum.

## B. Deploy (Netlify)
1. app.netlify.com > Add new site > Deploy manually.
2. This whole folder (or the zip's folder) drag & drop.
3. You get https://xxxx.netlify.app

## C. After deploy
1. Supabase > Authentication > URL Configuration > Site URL = your Netlify URL (also add in Redirect URLs).
2. Open site > Login / Setup > Create account > Sign in.
3. FIRST login must be from the device that has your existing data (it uploads local data to cloud). Then mobile login = same data.

## Security
- Only the publishable/anon key is in index.html (safe). NEVER put service_role key.
- RLS policies make each user see only their own data.
