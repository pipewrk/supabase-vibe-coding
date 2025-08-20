-- Optional: enable RLS but keep it effectively open.
alter table public.notes enable row level security;
create policy if not exists "select_all" on public.notes for select using (true);
create policy if not exists "insert_all"  on public.notes for insert with check (true);
