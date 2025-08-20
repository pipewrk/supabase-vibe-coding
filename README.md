# Supabase “Open Demo” ↔ Secure RLS (notes)

A tiny repo to **experience the default open demo** and then **lock it down**.
One table, one script, two outcomes:
- When the table is **OPEN**, unauthenticated insert/select **succeeds**.
- When the table is **SECURE** (RLS + owner-only), the same calls **fail / return []**.

## Quick start (2-3 mins)

1) Create a throwaway project in **Supabase Studio** → copy **Project URL** + **anon key** from **Settings → API**.
2) Create table `public.notes` in **Table editor**:
   - Keep `id (int8)` and `created_at (timestamptz default now())`.
   - Add `content (text)`.
   - **Flip RLS to Disabled** for the demo baseline (OPEN).
   - *(If you prefer SQL: run `sql/create_notes.sql` in Studio → SQL Editor.)*
3) Copy `.env.example` → `.env`, fill `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY`.
4) Run the smoke test:
   ```bash
   bash scripts/curl_open_demo.sh
   ```
   You’ll see an unauthenticated **INSERT** and **SELECT** succeed.

## Lock it down (owner-only)

Either do it in the **Studio GUI** (Add column `user_id uuid`, then three policies) or run:
```sql
-- sql/enable_rls_owner_only.sql
alter table public.notes enable row level security;
alter table public.notes add column if not exists user_id uuid;

-- read own
create policy if not exists "read_own"
on public.notes for select using (user_id = auth.uid());

-- insert own
create policy if not exists "insert_own"
on public.notes for insert with check (user_id = auth.uid());

-- update own
create policy if not exists "update_own"
on public.notes for update using (user_id = auth.uid());
```
Re-run the same smoke test. **INSERT** now returns a 401/403 error JSON; **SELECT** returns `[]`.
That’s RLS doing the work.

### Optional: the “RLS-OPEN” trap
If you want to illustrate “RLS on, still open,” run:
```
sql/optional/open_demo_rls_on_permissive.sql
```
It enables RLS but adds `USING (true)`/`WITH CHECK (true)`, so unauthenticated requests still pass.

### Undo / reset
- Back to **OPEN**: `sql/optional/disable_rls_open.sql`
- Clean slate: `sql/factory_reset.sql` then start again.

---

## VHS (optional, for the article)
Two tapes under `demo/` render clean, readable GIFs:
- `open-then-read.tape` insert + select when OPEN
- `secure-read.tape` select + insert after securing (shows `[]` and 401/403)

> Requires `vhs` and `jq`. These are **optional** for readers; they’re here so your article is reproducible.

---

## Edge Function (optional)
See `supabase/functions/complete/` for a minimal server-secret example (OpenAI). Pairing RLS + server secrets covers the two biggest holes: data exposure and key leakage.

---

To apply this template to any repo:
```
skeletor apply .
```
<p align="center">
  <sub>
  Scaffolded with <a href="https://github.com/theGeekist/skeletor" target="_blank">Skeletor</a>
  </sub>
</p>