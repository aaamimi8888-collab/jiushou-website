create table if not exists public.messages(id bigint generated always as identity primary key,created_at timestamptz default now(),name text,contact text,message text);
alter table public.messages enable row level security;
drop policy if exists "anon insert messages" on public.messages;
create policy "anon insert messages" on public.messages for insert to anon,authenticated with check(char_length(message)<2000);
drop policy if exists "admin read messages" on public.messages;
create policy "admin read messages" on public.messages for select to authenticated using(true);
