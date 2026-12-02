-- EduPilot : pilote administrateur uniquement. Exécuter dans un projet Supabase dédié.
-- Créer les comptes Auth dans le tableau de bord, puis autoriser explicitement leurs UUID.
begin;
create table if not exists public.school_admins(user_id uuid primary key references auth.users(id) on delete cascade);
create table if not exists public.school_records(id text primary key, module text not null check(module in ('employes','eleves','parents','classes','inscriptions','presences_employes','presences_eleves','conges','contrats','matieres','affectations','horaires','notes','frais_scolaires','paiements','salaires','recettes','depenses','fournisseurs','discipline','evenements','notifications','journal')), school_year text not null, payload jsonb not null check(jsonb_typeof(payload)='object'), archived boolean not null default false, created_at timestamptz default now(), updated_at timestamptz default now());
create index if not exists school_records_module_year on public.school_records(module,school_year);
create table if not exists public.school_settings(id integer primary key check(id=1), data jsonb not null default '{}');
alter table public.school_admins enable row level security;
alter table public.school_records enable row level security;
alter table public.school_settings enable row level security;
revoke all on public.school_admins from anon,authenticated;
revoke all on public.school_records from anon,authenticated;
revoke all on public.school_settings from anon,authenticated;
create or replace function public.is_school_admin() returns boolean language sql stable security definer set search_path='' as $$ select exists(select 1 from public.school_admins where user_id=auth.uid()) $$;
revoke all on function public.is_school_admin() from public;
grant execute on function public.is_school_admin() to authenticated;
grant select,insert,update on public.school_records,public.school_settings to authenticated;
drop policy if exists school_read on public.school_records;
create policy school_read on public.school_records for select to authenticated using(public.is_school_admin());
drop policy if exists school_insert on public.school_records;
create policy school_insert on public.school_records for insert to authenticated with check(public.is_school_admin());
drop policy if exists school_update on public.school_records;
create policy school_update on public.school_records for update to authenticated using(public.is_school_admin() and module<>'journal') with check(public.is_school_admin() and module<>'journal');
drop policy if exists settings_admin on public.school_settings;
create policy settings_admin on public.school_settings for all to authenticated using(public.is_school_admin()) with check(public.is_school_admin());
create or replace function public.school_touch() returns trigger language plpgsql set search_path='' as $$ begin new.updated_at=now(); return new; end $$;
drop trigger if exists school_touch on public.school_records;
create trigger school_touch before update on public.school_records for each row execute function public.school_touch();
commit;
-- Après création d'un compte dans Authentication > Users, exécuter avec son UUID réel :
-- insert into public.school_admins(user_id) values ('UUID_DU_COMPTE');
-- Ce schéma JSONB est un pilote, pas le modèle relationnel final du cahier des charges.
