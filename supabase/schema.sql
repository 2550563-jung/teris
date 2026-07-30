-- TERIS ARCADE public leaderboard
-- Realtime multiplayer uses ephemeral Broadcast/Presence channels and stores no board data.

create table if not exists public.tetris_scores (
  id bigint generated always as identity primary key,
  player_name text not null
    check (char_length(player_name) between 1 and 16),
  score integer not null
    check (score between 0 and 99999999),
  lines integer not null
    check (lines between 0 and 9999),
  level integer not null
    check (level between 1 and 999),
  mode text not null
    check (mode in ('solo', 'versus')),
  created_at timestamptz not null default now()
);

create index if not exists tetris_scores_ranking_idx
  on public.tetris_scores (score desc, created_at asc);

alter table public.tetris_scores enable row level security;

grant select, insert on table public.tetris_scores to anon, authenticated;
grant usage, select on sequence public.tetris_scores_id_seq to anon, authenticated;

drop policy if exists "Anyone can read tetris rankings" on public.tetris_scores;
create policy "Anyone can read tetris rankings"
  on public.tetris_scores
  for select
  to anon, authenticated
  using (true);

drop policy if exists "Anyone can submit a valid tetris score" on public.tetris_scores;
create policy "Anyone can submit a valid tetris score"
  on public.tetris_scores
  for insert
  to anon, authenticated
  with check (
    char_length(player_name) between 1 and 16
    and score between 0 and 99999999
    and lines between 0 and 9999
    and level between 1 and 999
    and mode in ('solo', 'versus')
  );

revoke update, delete, truncate, references, trigger
  on table public.tetris_scores
  from anon, authenticated;
