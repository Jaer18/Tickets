-- Ejecutar una sola vez en Supabase: SQL Editor > New query > Run

create table if not exists public.tickets (
  num        bigint generated always as identity primary key, -- número de ticket consecutivo
  id         text   not null unique,                          -- identificador interno de la app
  data       jsonb  not null,                                 -- datos completos del ticket
  created_at timestamptz not null default now()
);

-- Permisos de acceso a la tabla para usuarios con sesión iniciada
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.tickets to authenticated;

-- Seguridad: solo usuarios con sesión iniciada pueden leer y escribir
alter table public.tickets enable row level security;

create policy "tickets_select" on public.tickets for select to authenticated using (true);
create policy "tickets_insert" on public.tickets for insert to authenticated with check (true);
create policy "tickets_update" on public.tickets for update to authenticated using (true) with check (true);
create policy "tickets_delete" on public.tickets for delete to authenticated using (true);

-- Actualizaciones en tiempo real entre usuarios
alter publication supabase_realtime add table public.tickets;
