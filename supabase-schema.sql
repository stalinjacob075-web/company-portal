-- Run this whole file once in Supabase: Project -> SQL Editor -> New query -> paste -> Run

create extension if not exists "pgcrypto";

create table if not exists users (
  id uuid primary key default gen_random_uuid(),
  username text unique not null,
  password text not null,
  name text not null,
  role text not null default 'staff', -- 'owner' or 'staff'
  created_at timestamptz default now()
);

create table if not exists attendance (
  id uuid primary key default gen_random_uuid(),
  username text not null,
  name text not null,
  date date not null,
  check_in text,
  check_out text,
  unique (username, date)
);

create table if not exists updates (
  id uuid primary key default gen_random_uuid(),
  username text not null,
  name text not null,
  date date not null,
  time text not null,
  text text not null,
  created_at timestamptz default now()
);

create table if not exists meetings (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  date date not null,
  time text not null,
  notes text,
  created_by text,
  created_at timestamptz default now()
);

-- Default owner account (username: owner / password: owner123)
-- Change this password after first login by editing the row in Table Editor.
insert into users (username, password, name, role)
values ('owner', 'owner123', 'Owner', 'owner')
on conflict (username) do nothing;

-- This app manages its own login system (not Supabase Auth), so we keep
-- Row Level Security off and allow the public anon key to read/write.
-- This is fine for an internal team tool but means anyone with your
-- Supabase URL + anon key could read this data. Do not use for sensitive data.
alter table users disable row level security;
alter table attendance disable row level security;
alter table updates disable row level security;
alter table meetings disable row level security;
