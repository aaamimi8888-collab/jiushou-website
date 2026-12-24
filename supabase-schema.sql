-- 就手 JIU SHOU 官网数据库结构（Supabase SQL Editor 中整段运行）
create extension if not exists pgcrypto;

create table if not exists public.categories (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  name_en text default '',
  image_url text default '',
  sort int default 0,
  visible boolean default true,
  created_at timestamptz default now()
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  name_en text default '',
  category_id uuid references public.categories(id) on delete set null,
  cover_url text default '',
  images jsonb default '[]'::jsonb,
  intro text default '',
  specs text default '',
  layers text default '',
  material text default '',
  features text default '',
  description text default '',
  status text default 'draft' check (status in ('draft','published','offline')),
  featured boolean default false,
  sort int default 0,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists public.settings (
  key text primary key,
  value text default '',
  updated_at timestamptz default now()
);

alter table public.categories enable row level security;
alter table public.products enable row level security;
alter table public.settings enable row level security;

-- 公开读：可见分类、已发布产品、全部设置
drop policy if exists "public read categories" on public.categories;
create policy "public read categories" on public.categories for select using (visible = true);
drop policy if exists "public read products" on public.products;
create policy "public read products" on public.products for select using (status = 'published');
drop policy if exists "public read settings" on public.settings;
create policy "public read settings" on public.settings for select using (true);

-- 登录用户（管理员）全权限
drop policy if exists "admin all categories" on public.categories;
create policy "admin all categories" on public.categories for all to authenticated using (true) with check (true);
drop policy if exists "admin all products" on public.products;
create policy "admin all products" on public.products for all to authenticated using (true) with check (true);
drop policy if exists "admin all settings" on public.settings;
create policy "admin all settings" on public.settings for all to authenticated using (true) with check (true);

-- 预留六大分类（不虚构产品）
insert into public.categories (name, name_en, sort) values
('高端抽纸系列','Premium Facial Tissue',1),
('经典卷纸系列','Classic Roll Tissue',2),
('便携手帕纸系列','Pocket Tissue',3),
('厨房纸巾系列','Kitchen Towel',4),
('湿纸巾系列','Wet Wipes',5),
('精品礼盒系列','Gift Collection',6)
on conflict do nothing;

insert into public.settings (key, value) values
('slogan','以细腻之质，成就日常之美。'),
('hero_image','hero.jpg'),
('contact_phone',''),
('contact_email',''),
('contact_address',''),
('wechat_qr',''),
('footer_text','就手 JIU SHOU · 生活优纸伴侣')
on conflict (key) do nothing;
