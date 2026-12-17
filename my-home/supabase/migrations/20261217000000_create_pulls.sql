create table if not exists public.pulls (
  id bigint generated always as identity primary key,
  client_id text not null,
  exercise text not null check (exercise in ('walk','run','fight','tennis','badminton')),
  rarity text not null check (rarity in ('N','R','SR','SSR')),
  created_at timestamptz not null default now()
);
create index if not exists pulls_client_idx on public.pulls (client_id, created_at desc);

alter table public.pulls enable row level security;
create policy "anyone can insert pulls" on public.pulls for insert to anon with check (true);
create policy "anyone can read pulls" on public.pulls for select to anon using (true);
