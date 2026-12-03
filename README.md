# Prep Tracker

Interactive .NET + Angular interview preparation checklist with per-topic checkboxes and live completion percentages. User progress syncs across devices through Supabase authentication and database.

## Setup

1. Create a project at https://supabase.com.
2. In Supabase SQL Editor, run the contents of supabase-schema.sql.
3. In index.html, replace YOUR_SUPABASE_PROJECT_URL and YOUR_SUPABASE_ANON_KEY with the Project URL and anon/public key from Supabase Project Settings -> API. Never use the service_role key in browser code.
4. In GitHub, open Settings -> Pages -> Deploy from a branch -> main -> /(root) -> Save.
5. Open the Pages URL shown in Settings -> Pages. Create an account with your email and a password you choose privately.

The table uses Row Level Security so each account can read and update only its own progress. If email confirmation is enabled, confirm your email before signing in.
