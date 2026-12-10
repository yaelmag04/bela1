-- =====================================================================
-- Bela · base de datos compartida
-- Cómo usarlo: Supabase › SQL Editor › New query › pegá TODO este archivo › Run.
-- Se puede volver a correr sin romper nada.
-- =====================================================================

-- ---------- TABLAS ----------
create table if not exists public.profiles(
  id uuid primary key references auth.users(id) on delete cascade,
  name text, phone text, mode text,
  consent_at timestamptz,
  created_at timestamptz default now(), updated_at timestamptz default now());

create table if not exists public.businesses(
  id text primary key,
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text, category text, address text,
  data jsonb not null,
  created_at timestamptz default now(), updated_at timestamptz default now());

create table if not exists public.bookings(
  id text primary key,
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  biz_id text not null references public.businesses(id) on delete cascade,
  biz_owner uuid not null,
  start_at text not null,
  status text not null,
  data jsonb not null,
  created_at timestamptz default now(), updated_at timestamptz default now());
-- nadie puede reservar el mismo horario dos veces en el mismo negocio
create unique index if not exists bookings_sin_superposicion on public.bookings(biz_id, start_at) where status <> 'cancelado';

create table if not exists public.offers(
  id text primary key,
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  biz_id text not null references public.businesses(id) on delete cascade,
  data jsonb not null,
  created_at timestamptz default now());

create table if not exists public.threads(
  id text primary key,
  client_owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  biz_id text not null references public.businesses(id) on delete cascade,
  biz_owner uuid not null,
  data jsonb not null,
  created_at timestamptz default now());

create table if not exists public.messages(
  id text primary key,
  thread_id text not null references public.threads(id) on delete cascade,
  sender uuid not null default auth.uid(),
  client_owner uuid not null,
  biz_owner uuid not null,
  data jsonb not null,
  created_at timestamptz default now());

-- preguntas (q), respuestas (a), tips (t), "me sirvió" (l), recomendaciones (r), seguir (f)
create table if not exists public.community(
  id text primary key,
  kind text not null,
  ref text,
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null,
  created_at timestamptz default now());

-- ---------- SEGURIDAD (Row Level Security) ----------
alter table public.profiles   enable row level security;
alter table public.businesses enable row level security;
alter table public.bookings   enable row level security;
alter table public.offers     enable row level security;
alter table public.threads    enable row level security;
alter table public.messages   enable row level security;
alter table public.community  enable row level security;

-- Perfiles: cada persona ve y edita solo el suyo (vos los ves todos desde el panel)
drop policy if exists "perfil ver"    on public.profiles;
drop policy if exists "perfil crear"  on public.profiles;
drop policy if exists "perfil editar" on public.profiles;
create policy "perfil ver"    on public.profiles for select to authenticated using (id = auth.uid());
create policy "perfil crear"  on public.profiles for insert to authenticated with check (id = auth.uid());
create policy "perfil editar" on public.profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());

-- Negocios: los ve todo el mundo, los edita solo su dueña
drop policy if exists "negocios ver"    on public.businesses;
drop policy if exists "negocios crear"  on public.businesses;
drop policy if exists "negocios editar" on public.businesses;
drop policy if exists "negocios borrar" on public.businesses;
create policy "negocios ver"    on public.businesses for select using (true);
create policy "negocios crear"  on public.businesses for insert to authenticated with check (owner = auth.uid());
create policy "negocios editar" on public.businesses for update to authenticated using (owner = auth.uid()) with check (owner = auth.uid());
create policy "negocios borrar" on public.businesses for delete to authenticated using (owner = auth.uid());

-- Reservas: solo las ven la clienta y el negocio
drop policy if exists "reservas ver"    on public.bookings;
drop policy if exists "reservas crear"  on public.bookings;
drop policy if exists "reservas editar" on public.bookings;
drop policy if exists "reservas borrar" on public.bookings;
create policy "reservas ver"    on public.bookings for select to authenticated using (owner = auth.uid() or biz_owner = auth.uid());
create policy "reservas crear"  on public.bookings for insert to authenticated with check (
  (owner = auth.uid() or biz_owner = auth.uid())
  and exists (select 1 from public.businesses b where b.id = biz_id and b.owner = biz_owner));
create policy "reservas editar" on public.bookings for update to authenticated using (owner = auth.uid() or biz_owner = auth.uid());
create policy "reservas borrar" on public.bookings for delete to authenticated using (owner = auth.uid() or biz_owner = auth.uid());

-- Ofertas: públicas, las publica el negocio
drop policy if exists "ofertas ver"    on public.offers;
drop policy if exists "ofertas crear"  on public.offers;
drop policy if exists "ofertas editar" on public.offers;
drop policy if exists "ofertas borrar" on public.offers;
create policy "ofertas ver"    on public.offers for select using (true);
create policy "ofertas crear"  on public.offers for insert to authenticated with check (
  owner = auth.uid() and exists (select 1 from public.businesses b where b.id = biz_id and b.owner = auth.uid()));
create policy "ofertas editar" on public.offers for update to authenticated using (owner = auth.uid());
create policy "ofertas borrar" on public.offers for delete to authenticated using (owner = auth.uid());

-- Conversaciones y mensajes: solo las dos partes
drop policy if exists "chats ver"    on public.threads;
drop policy if exists "chats crear"  on public.threads;
drop policy if exists "chats editar" on public.threads;
drop policy if exists "chats borrar" on public.threads;
create policy "chats ver"    on public.threads for select to authenticated using (client_owner = auth.uid() or biz_owner = auth.uid());
create policy "chats crear"  on public.threads for insert to authenticated with check (
  client_owner = auth.uid() and exists (select 1 from public.businesses b where b.id = biz_id and b.owner = biz_owner));
create policy "chats editar" on public.threads for update to authenticated using (client_owner = auth.uid() or biz_owner = auth.uid());
create policy "chats borrar" on public.threads for delete to authenticated using (client_owner = auth.uid() or biz_owner = auth.uid());

drop policy if exists "mensajes ver"    on public.messages;
drop policy if exists "mensajes crear"  on public.messages;
drop policy if exists "mensajes borrar" on public.messages;
create policy "mensajes ver"    on public.messages for select to authenticated using (client_owner = auth.uid() or biz_owner = auth.uid());
create policy "mensajes crear"  on public.messages for insert to authenticated with check (
  sender = auth.uid() and auth.uid() in (client_owner, biz_owner)
  and exists (select 1 from public.threads t where t.id = thread_id and t.client_owner = messages.client_owner and t.biz_owner = messages.biz_owner));
create policy "mensajes borrar" on public.messages for delete to authenticated using (sender = auth.uid());

-- Comunidad: pública, cada una edita lo suyo
drop policy if exists "comunidad ver"    on public.community;
drop policy if exists "comunidad crear"  on public.community;
drop policy if exists "comunidad editar" on public.community;
drop policy if exists "comunidad borrar" on public.community;
create policy "comunidad ver"    on public.community for select using (true);
create policy "comunidad crear"  on public.community for insert to authenticated with check (owner = auth.uid());
create policy "comunidad editar" on public.community for update to authenticated using (owner = auth.uid());
create policy "comunidad borrar" on public.community for delete to authenticated using (owner = auth.uid());

-- ---------- FUNCIONES ----------
-- Horarios ocupados de todos los negocios (sin datos de las clientas)
create or replace function public.busy_all()
returns table(id text, biz_id text, start_at text, min int)
language sql security definer set search_path = public as $$
  select b.id, b.biz_id, b.start_at, coalesce((b.data->>'min')::int, 60)
  from public.bookings b
  where b.status <> 'cancelado' and b.start_at >= to_char(now() - interval '1 day', 'YYYY-MM-DD');
$$;

-- Reseñas públicas: solo nombre y la inicial del apellido
create or replace function public.public_reviews()
returns table(id text, biz_id text, client text, svc text, start_at text, review jsonb)
language sql security definer set search_path = public as $$
  select b.id, b.biz_id,
    split_part(coalesce(b.data->>'clientName',''),' ',1) ||
      case when split_part(coalesce(b.data->>'clientName',''),' ',2) <> ''
           then ' ' || left(split_part(b.data->>'clientName',' ',2),1) || '.' else '' end,
    b.data->>'svcName', b.start_at, b.data->'review'
  from public.bookings b
  where jsonb_typeof(b.data->'review') = 'object';
$$;

-- Borrar todos mis datos (botón "Borrar todos mis datos" de la app)
create or replace function public.delete_my_data()
returns void language plpgsql security definer set search_path = public as $$
begin
  delete from public.messages  where client_owner = auth.uid() or biz_owner = auth.uid() or sender = auth.uid();
  delete from public.threads   where client_owner = auth.uid() or biz_owner = auth.uid();
  delete from public.bookings  where owner = auth.uid() or biz_owner = auth.uid();
  delete from public.offers    where owner = auth.uid();
  delete from public.community where owner = auth.uid();
  delete from public.businesses where owner = auth.uid();
  delete from public.profiles  where id = auth.uid();
end $$;

revoke execute on function public.delete_my_data() from public, anon;
grant execute on function public.busy_all() to anon, authenticated;
grant execute on function public.public_reviews() to anon, authenticated;
grant execute on function public.delete_my_data() to authenticated;

-- ---------- FOTOS ----------
insert into storage.buckets (id, name, public) values ('fotos', 'fotos', true) on conflict (id) do nothing;
drop policy if exists "fotos ver propias" on storage.objects;
drop policy if exists "fotos subir"       on storage.objects;
drop policy if exists "fotos editar"      on storage.objects;
drop policy if exists "fotos borrar"      on storage.objects;
create policy "fotos ver propias" on storage.objects for select to authenticated using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "fotos subir"       on storage.objects for insert to authenticated with check (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "fotos editar"      on storage.objects for update to authenticated using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "fotos borrar"      on storage.objects for delete to authenticated using (bucket_id = 'fotos' and (storage.foldername(name))[1] = auth.uid()::text);

-- ---------- TIEMPO REAL (mensajes y reservas al instante) ----------
do $$
declare t text;
begin
  foreach t in array array['bookings','messages','threads','businesses','offers','community'] loop
    begin
      execute format('alter publication supabase_realtime add table public.%I', t);
    exception when duplicate_object then null;
    end;
  end loop;
end $$;

-- ---------- VISTAS PARA VOS (Table Editor o SQL Editor) ----------
-- security_invoker: desde la app cada persona sigue viendo solo lo suyo; vos, desde el panel, ves todo.
create or replace view public.v_registros with (security_invoker = true) as
  select name as nombre, phone as whatsapp, mode as modo, consent_at as acepto_privacidad, created_at as registro
  from public.profiles order by created_at desc;

create or replace view public.v_emprendimientos with (security_invoker = true) as
  select b.name as nombre, b.category as rubro, b.address as direccion, b.data->>'phone' as whatsapp,
         jsonb_array_length(coalesce(b.data->'services','[]'::jsonb)) as servicios,
         jsonb_array_length(coalesce(b.data->'photos','[]'::jsonb)) as fotos,
         (b.data->>'verified')::boolean as verificado, b.created_at as alta
  from public.businesses b order by b.created_at desc;

create or replace view public.v_reservas with (security_invoker = true) as
  select n.name as negocio, r.data->>'clientName' as clienta, r.data->>'clientPhone' as whatsapp,
         r.data->>'svcName' as servicio, r.start_at as turno, r.status as estado,
         (r.data->>'price')::numeric as precio, (r.data->>'sena')::numeric as sena, r.created_at as reservado
  from public.bookings r join public.businesses n on n.id = r.biz_id order by r.start_at desc;
