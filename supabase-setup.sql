-- 별빛 크리스마스 마을: 소원 카드·눈사람을 모두가 함께 보는 저장소
-- Supabase(또는 Lovable Cloud)의 SQL Editor에 붙여넣고 실행하세요.

create table if not exists public.village_items (
  id uuid primary key default gen_random_uuid(),
  kind text not null check (kind in ('wishes', 'snowmen')),
  data jsonb not null check (pg_column_size(data) < 2000),
  at bigint not null default (extract(epoch from now()) * 1000)::bigint,
  created_at timestamptz not null default now()
);

create index if not exists village_items_kind_at on public.village_items (kind, at desc);

alter table public.village_items enable row level security;

-- 로그인 없이 누구나 읽고 새로 쓸 수 있게 (수정·삭제는 불가)
drop policy if exists "village read" on public.village_items;
create policy "village read" on public.village_items
  for select to anon, authenticated using (true);

drop policy if exists "village insert" on public.village_items;
create policy "village insert" on public.village_items
  for insert to anon, authenticated
  with check (kind in ('wishes', 'snowmen') and pg_column_size(data) < 2000);

-- 새 소원·눈사람이 실시간으로 다른 사람 화면에 나타나게
do $$ begin
  alter publication supabase_realtime add table public.village_items;
exception when duplicate_object then null; end $$;
