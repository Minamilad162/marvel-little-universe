# My Little Universe — Marvel, 23 to 24

Run `npm install` and `npm run dev` for a local preview (local browser storage only). Run `npm run build` for production. In a dedicated Supabase project, execute `supabase/setup.sql` in SQL Editor. Create a Cloudflare Pages project from this directory/repository, build command `npm run build`, output `dist`. Set server-side Pages Functions secrets `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` (legacy service role JWT); never put them in VITE variables. Deploy and check GET /api/journal and save/reload. No login; all visitors to the URL can read and modify the same journal. Do not store confidential information. Letter sealing is a UI feature, not cryptographic protection. Birthday is entered on the letter page rather than guessed. Production does not silently fall back to local storage. No photo upload. No analytics. The demo uses sample-free initial state.

## Cloudflare Workers deployment
Build: `npm run build`; deploy: `npx wrangler deploy`; root: repository root. Set runtime SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY (secret). GET /api/journal or /api/state should return JSON. No authentication: anyone with access to the public website can read and modify journal data.

## V3 simplified edition
Two visible sections only: My Dreams (home, all dreams and completion) and Goodbye, 23 (reflection). Existing JSON keys are retained for compatibility and hidden sections are not erased. No SQL migration required. Existing reflection answers retain their numeric keys; new prompts append keys 6–9.

## V4 editing and sync fix
Editing is available even if the initial API request fails. Pending edits are stored locally, replayed against the latest database version, and retried automatically. The footer distinguishes local-only and cloud-saved changes; Retry sync triggers a fresh attempt. A local draft is not a cloud backup until the server confirms it. Existing hidden fields are preserved. No SQL changes needed.
