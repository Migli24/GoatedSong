-- GoatedSong : mise à jour n°2 (à coller dans Supabase > SQL Editor, puis Run)

-- 1) Défi du jour : ses votes sont rangés sous la date du jour (ex. 20261201) au lieu d'une année.
alter table public.votes drop constraint if exists votes_year_check;
alter table public.votes add constraint votes_year_check check (year between 1970 and 99991231);

-- 2) Signalements d'extraits et suggestions de sons qui manquent.
create table if not exists public.feedback (
  id         bigint generated always as identity primary key,
  kind       text        not null check (kind in ('report','banger')),
  mode       text        not null check (char_length(mode) <= 20),
  year       int         not null check (year between 1900 and 99991231),
  song       text        not null check (char_length(song) between 1 and 300),
  reason     text        not null default '' check (char_length(reason) <= 20),
  msg        text        not null default '' check (char_length(msg) <= 500),
  voter      uuid,
  created_at timestamptz not null default now()
);
alter table public.feedback enable row level security;  -- personne ne lit la table depuis le site

create or replace function public.send_feedback(p_kind text, p_mode text, p_year int, p_song text, p_reason text, p_msg text, p_voter uuid)
returns void
language sql
security definer
set search_path = public
as $$
  insert into feedback (kind, mode, year, song, reason, msg, voter)
  values (p_kind, p_mode, p_year, p_song, coalesce(p_reason,''), coalesce(p_msg,''), p_voter);
$$;
revoke all on function public.send_feedback(text, text, int, text, text, text, uuid) from public;
grant execute on function public.send_feedback(text, text, int, text, text, text, uuid) to anon, authenticated;
