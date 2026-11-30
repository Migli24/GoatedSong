-- Sauve ton son : base des votes (à coller dans Supabase > SQL Editor, puis Run)

-- Un vote par navigateur (voter) et par année ; changer d'avis remplace le vote.
create table if not exists public.votes (
  year       int         not null check (year between 1970 and 2100),
  song       text        not null check (char_length(song) between 1 and 200),
  voter      uuid        not null,
  updated_at timestamptz not null default now(),
  primary key (year, voter)
);

-- Personne ne lit ni n'écrit la table directement : tout passe par les deux fonctions ci-dessous.
alter table public.votes enable row level security;

create or replace function public.cast_vote(p_year int, p_song text, p_voter uuid)
returns void
language sql
security definer
set search_path = public
as $$
  insert into votes (year, song, voter) values (p_year, p_song, p_voter)
  on conflict (year, voter) do update set song = excluded.song, updated_at = now();
$$;

create or replace function public.get_votes(p_year int)
returns table (song text, n bigint)
language sql
security definer
stable
set search_path = public
as $$
  select song, count(*) from votes where year = p_year group by song;
$$;

revoke all on function public.cast_vote(int, text, uuid) from public;
revoke all on function public.get_votes(int) from public;
grant execute on function public.cast_vote(int, text, uuid) to anon, authenticated;
grant execute on function public.get_votes(int) to anon, authenticated;
