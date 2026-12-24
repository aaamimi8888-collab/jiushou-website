create table if not exists public.page_views(
 id bigint generated always as identity primary key,
 created_at timestamptz not null default now(),
 path text, page text, product_id uuid, product_name text,
 session_id text, visitor_id text, device text, source text,
 country text, referrer text, user_agent text);
create index if not exists page_views_created_idx on public.page_views(created_at desc);
alter table public.page_views enable row level security;
drop policy if exists "anon insert views" on public.page_views;
create policy "anon insert views" on public.page_views for insert to anon,authenticated with check(true);
drop policy if exists "admin read views" on public.page_views;
create policy "admin read views" on public.page_views for select to authenticated using(true);
