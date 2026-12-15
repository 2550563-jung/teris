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

grant select on table public.tetris_scores to anon, authenticated;
grant usage, select on sequence public.tetris_scores_id_seq to anon, authenticated;

drop policy if exists "Anyone can read tetris rankings" on public.tetris_scores;
create policy "Anyone can read tetris rankings"
  on public.tetris_scores
  for select
  to anon, authenticated
  using (true);

-- 점수 올리기는 게임 모음 계정으로 로그인한 사람만, public.hub_legacy_submit 함수로 합니다.
-- (이름 = 게임 모음 아이디라서 겹치지 않음. 게임 모음 공용 골드도 함께 지급)
drop policy if exists "Anyone can submit a valid tetris score" on public.tetris_scores;
revoke insert on table public.tetris_scores from anon, authenticated;

revoke update, delete, truncate, references, trigger
  on table public.tetris_scores
  from anon, authenticated;
