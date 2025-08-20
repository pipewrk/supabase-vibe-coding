-- Drop policies, disable RLS, and drop the table (idempotent).
do $$
begin
  if exists (select 1 from information_schema.tables where table_schema='public' and table_name='notes') then
    begin
      if exists (select 1 from pg_policies where schemaname='public' and tablename='notes') then
        execute 'drop policy if exists "select_all" on public.notes';
        execute 'drop policy if exists "insert_all" on public.notes';
        execute 'drop policy if exists "read_own" on public.notes';
        execute 'drop policy if exists "insert_own" on public.notes';
        execute 'drop policy if exists "update_own" on public.notes';
      end if;
      begin execute 'alter table public.notes disable row level security'; exception when others then null; end;
      drop table if exists public.notes cascade;
    end;
  end if;
end$$;
