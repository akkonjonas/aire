-- Aire · tabla de progreso por usuario (tabla propia, para compartir proyecto con otras apps)
-- Pegá esto en Supabase → SQL Editor → New query → Run.

create table if not exists public.aire_progreso (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  estado     jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.aire_progreso enable row level security;

-- Cada persona solo puede ver y modificar su propia fila.
drop policy if exists "ver mi progreso" on public.aire_progreso;
create policy "ver mi progreso" on public.aire_progreso
  for select using (auth.uid() = user_id);

drop policy if exists "crear mi progreso" on public.aire_progreso;
create policy "crear mi progreso" on public.aire_progreso
  for insert with check (auth.uid() = user_id);

drop policy if exists "actualizar mi progreso" on public.aire_progreso;
create policy "actualizar mi progreso" on public.aire_progreso
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "borrar mi progreso" on public.aire_progreso;
create policy "borrar mi progreso" on public.aire_progreso
  for delete using (auth.uid() = user_id);
