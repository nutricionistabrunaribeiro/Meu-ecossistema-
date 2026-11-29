-- V97 | Minha Comunicação
-- Execute este arquivo no Supabase SQL Editor do projeto Meu Ecossistema.

create table if not exists public.comunicacao_registros (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  tipo text not null check (tipo in ('audio','resposta','conclusao')),
  dia_desafio integer check (dia_desafio between 1 and 30),
  titulo text,
  categoria text,
  resposta_texto text,
  avaliacao jsonb,
  storage_path text,
  duracao_segundos integer,
  created_at timestamptz not null default now()
);

create index if not exists comunicacao_registros_user_created_idx
  on public.comunicacao_registros (user_id, created_at desc);

alter table public.comunicacao_registros enable row level security;

grant select, insert, delete on public.comunicacao_registros to authenticated;

drop policy if exists "Usuário lê seus registros de comunicação" on public.comunicacao_registros;
create policy "Usuário lê seus registros de comunicação"
  on public.comunicacao_registros for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Usuário cria seus registros de comunicação" on public.comunicacao_registros;
create policy "Usuário cria seus registros de comunicação"
  on public.comunicacao_registros for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Usuário exclui seus registros de comunicação" on public.comunicacao_registros;
create policy "Usuário exclui seus registros de comunicação"
  on public.comunicacao_registros for delete to authenticated
  using (auth.uid() = user_id);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('comunicacao-audios', 'comunicacao-audios', false, 52428800,
        array['audio/mp4','audio/webm','audio/mpeg','audio/wav','audio/x-wav'])
on conflict (id) do update set
  public = false,
  file_size_limit = 52428800,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Usuário envia seus áudios de comunicação" on storage.objects;
create policy "Usuário envia seus áudios de comunicação"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'comunicacao-audios' and auth.uid()::text = (storage.foldername(name))[1]);

drop policy if exists "Usuário lê seus áudios de comunicação" on storage.objects;
create policy "Usuário lê seus áudios de comunicação"
  on storage.objects for select to authenticated
  using (bucket_id = 'comunicacao-audios' and auth.uid()::text = (storage.foldername(name))[1]);

drop policy if exists "Usuário exclui seus áudios de comunicação" on storage.objects;
create policy "Usuário exclui seus áudios de comunicação"
  on storage.objects for delete to authenticated
  using (bucket_id = 'comunicacao-audios' and auth.uid()::text = (storage.foldername(name))[1]);
