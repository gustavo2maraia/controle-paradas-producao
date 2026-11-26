-- Controle de Paradas da Produção
-- Execute este SQL no SQL Editor do seu projeto Supabase.

create table if not exists public.production_stops (
  id text primary key,
  line text not null,
  equipment text,
  category text not null,
  description text not null,
  start_at timestamptz not null,
  end_at timestamptz,
  created_at timestamptz not null default now(),
  constraint valid_stop_time check (end_at is null or end_at >= start_at)
);

alter table public.production_stops enable row level security;

-- Usuários autenticados podem consultar, registrar, editar e excluir registros.
-- Crie os usuários pela área Authentication do Supabase.
drop policy if exists "Authenticated users can read production stops" on public.production_stops;
create policy "Authenticated users can read production stops"
on public.production_stops for select
to authenticated using (true);

drop policy if exists "Authenticated users can insert production stops" on public.production_stops;
create policy "Authenticated users can insert production stops"
on public.production_stops for insert
to authenticated with check (true);

drop policy if exists "Authenticated users can update production stops" on public.production_stops;
create policy "Authenticated users can update production stops"
on public.production_stops for update
to authenticated using (true) with check (true);

drop policy if exists "Authenticated users can delete production stops" on public.production_stops;
create policy "Authenticated users can delete production stops"
on public.production_stops for delete
to authenticated using (true);
