-- v100 — Minha Caneta (já aplicado no projeto Supabase conectado)
create table if not exists public.acompanhamento_caneta (
  user_id uuid primary key references auth.users(id) on delete cascade,
  dados jsonb not null default '{"perfil":{},"aplicacoes":[],"registros":[]}'::jsonb,
  atualizado_em timestamptz not null default now()
);
alter table public.acompanhamento_caneta enable row level security;
drop policy if exists "Acesso proprio acompanhamento caneta" on public.acompanhamento_caneta;
create policy "Acesso proprio acompanhamento caneta"
on public.acompanhamento_caneta for all to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);
grant select, insert, update, delete on public.acompanhamento_caneta to authenticated;
do $$ begin
 if not exists (select 1 from pg_publication_tables where pubname='supabase_realtime' and schemaname='public' and tablename='acompanhamento_caneta') then
  alter publication supabase_realtime add table public.acompanhamento_caneta;
 end if;
end $$;
