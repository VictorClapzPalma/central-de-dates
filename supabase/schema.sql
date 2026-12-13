-- Central de Dates · estrutura do banco no Supabase
-- Rode este arquivo inteiro no SQL Editor do projeto, e depois o seed.sql.

-- 1. Uma tabela só: cada "documento" do app é uma linha (dates/..., match/..., eventos/..., config/...)
create table if not exists public.docs (
  path       text primary key,
  col        text not null,
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
create index if not exists docs_col_idx on public.docs (col);
alter table public.docs replica identity full;

-- 2. Quem tem o link edita: a chave pública (anon) pode ler e escrever
alter table public.docs enable row level security;
drop policy if exists "link - ler" on public.docs;
drop policy if exists "link - inserir" on public.docs;
drop policy if exists "link - alterar" on public.docs;
drop policy if exists "link - apagar" on public.docs;
create policy "link - ler"     on public.docs for select to anon, authenticated using (true);
create policy "link - inserir" on public.docs for insert to anon, authenticated with check (true);
create policy "link - alterar" on public.docs for update to anon, authenticated using (true) with check (true);
create policy "link - apagar"  on public.docs for delete to anon, authenticated using (true);

-- 3. Tempo real: o que um salva aparece na hora no celular do outro
do $$ begin
  alter publication supabase_realtime add table public.docs;
exception when duplicate_object then null; end $$;

-- 4. Fotos: bucket público "fotos"
insert into storage.buckets (id, name, public) values ('fotos', 'fotos', true)
on conflict (id) do update set public = true;
drop policy if exists "fotos - ler" on storage.objects;
drop policy if exists "fotos - enviar" on storage.objects;
create policy "fotos - ler"    on storage.objects for select to anon, authenticated using (bucket_id = 'fotos');
create policy "fotos - enviar" on storage.objects for insert to anon, authenticated with check (bucket_id = 'fotos');
