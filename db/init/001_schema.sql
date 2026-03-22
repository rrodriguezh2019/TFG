create schema if not exists vr;

create table if not exists vr.users (
  id            bigserial primary key,
  username      text not null unique,
  full_name     text not null,
  created_at    timestamptz not null default now()
);

create table if not exists vr.experiences (
  id            bigserial primary key,
  title         text not null,
  category      text not null,
  difficulty    int not null check (difficulty between 1 and 5),
  created_at    timestamptz not null default now()
);

create table if not exists vr.sessions (
  id             bigserial primary key,
  user_id        bigint not null references vr.users(id) on delete restrict,
  experience_id  bigint not null references vr.experiences(id) on delete restrict,
  started_at     timestamptz not null,
  ended_at       timestamptz,
  check (ended_at is null or ended_at > started_at)
);

create index if not exists idx_sessions_user_id on vr.sessions(user_id);
create index if not exists idx_sessions_experience_id on vr.sessions(experience_id);
create index if not exists idx_sessions_started_at on vr.sessions(started_at);
