alter table public.notes enable row level security;
alter table public.notes add column if not exists user_id uuid;

do $$
begin
  if exists (select 1 from pg_policies where schemaname='public' and tablename='notes' and policyname='select_all')
  then execute 'drop policy "select_all" on public.notes'; end if;
  if exists (select 1 from pg_policies where schemaname='public' and tablename='notes' and policyname='insert_all')
  then execute 'drop policy "insert_all" on public.notes'; end if;
end$$;

create policy if not exists "read_own"
on public.notes for select using (user_id = auth.uid());

create policy if not exists "insert_own"
on public.notes for insert with check (user_id = auth.uid());

create policy if not exists "update_own"
on public.notes for update using (user_id = auth.uid());
