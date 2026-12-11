-- Crowdpulse · esquema Supabase (pegar en SQL Editor)
-- Reacciones y presencia viajan por Realtime Broadcast/Presence (no se guardan).
-- Encuestas, votos y preguntas sí se guardan en Postgres con RLS.

create table if not exists public.polls (
  id uuid primary key,
  room text not null check (char_length(room) between 3 and 8),
  question text not null check (char_length(question) <= 200),
  options jsonb not null,
  created_at timestamptz not null default now()
);

create table if not exists public.votes (
  poll_id uuid not null references public.polls(id) on delete cascade,
  room text not null,
  option int not null check (option between 0 and 5),
  voter uuid not null,
  primary key (poll_id, voter)            -- 1 voto por persona por encuesta
);

create table if not exists public.questions (
  id uuid primary key,
  room text not null,
  body text not null check (char_length(body) between 1 and 200),
  created_at timestamptz not null default now()
);

create table if not exists public.upvotes (
  question_id uuid not null references public.questions(id) on delete cascade,
  room text not null,
  voter uuid not null,
  primary key (question_id, voter)        -- 1 voto a favor por persona
);

create index if not exists polls_room_idx on public.polls(room, created_at desc);
create index if not exists votes_room_idx on public.votes(room);
create index if not exists questions_room_idx on public.questions(room);
create index if not exists upvotes_room_idx on public.upvotes(room);

alter table public.polls enable row level security;
alter table public.votes enable row level security;
alter table public.questions enable row level security;
alter table public.upvotes enable row level security;

-- Salas públicas y anónimas: se permite leer e insertar; nunca actualizar ni borrar.
do $$ declare t text; begin
  foreach t in array array['polls','votes','questions','upvotes'] loop
    execute format('drop policy if exists "read %1$s" on public.%1$s', t);
    execute format('create policy "read %1$s" on public.%1$s for select to anon, authenticated using (true)', t);
    execute format('drop policy if exists "insert %1$s" on public.%1$s', t);
    execute format('create policy "insert %1$s" on public.%1$s for insert to anon, authenticated with check (true)', t);
  end loop;
end $$;
