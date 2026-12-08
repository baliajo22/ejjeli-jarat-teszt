-- Éjjeli Járat – a tisztek címert javasolhatnak a vezetőnek
-- Supabase: SQL Editor -> New query -> illeszd be -> Run (egyszer kell; a régi játékverziót nem zavarja)
-- A tisztek kérései táblában eddig csak fejlesztés ('upg') lehetett, mostantól címerjavaslat ('emb') is.
alter table public.guild_requests drop constraint if exists guild_requests_kind_check;
alter table public.guild_requests add constraint guild_requests_kind_check check (kind in ('upg','emb'));
