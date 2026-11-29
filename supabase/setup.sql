create table if not exists public.marvel_journal (id integer primary key check(id=1), data jsonb not null default '{"wishes":[],"wins":[],"first":[],"gratitude":[],"reflection":{},"letter":{},"birthday":""}'::jsonb, version integer not null default 0 check(version>=0));
alter table public.marvel_journal enable row level security;
revoke all on public.marvel_journal from public, anon, authenticated;
grant select, update on public.marvel_journal to service_role;
insert into public.marvel_journal(id) values(1) on conflict do nothing;
