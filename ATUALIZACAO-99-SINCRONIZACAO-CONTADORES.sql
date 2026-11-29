create table if not exists public.ecossistema_contadores (
  user_id uuid primary key references auth.users(id) on delete cascade,
  contadores jsonb not null default '[]'::jsonb,
  atualizado_em timestamptz not null default now()
);

alter table public.ecossistema_contadores enable row level security;
drop policy if exists "Usuário acessa seus contadores" on public.ecossistema_contadores;
create policy "Usuário acessa seus contadores" on public.ecossistema_contadores
for all to authenticated using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);
grant select, insert, update, delete on public.ecossistema_contadores to authenticated;
do $$ begin
  if not exists (select 1 from pg_publication_tables where pubname='supabase_realtime' and schemaname='public' and tablename='ecossistema_contadores') then
    alter publication supabase_realtime add table public.ecossistema_contadores;
  end if;
end $$;
