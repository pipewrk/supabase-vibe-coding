-- Create table for the demo. If you use the Table Editor, disable the RLS toggle.
create table if not exists public.notes (
  id bigserial primary key,
  content text not null,
  created_at timestamptz default now()
);
