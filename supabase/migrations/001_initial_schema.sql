-- Brands
create table if not exists brands (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  logo_url text,
  created_at timestamptz not null default now()
);

-- Flavors
create table if not exists flavors (
  id uuid primary key default gen_random_uuid(),
  brand_id uuid not null references brands(id) on delete cascade,
  name text not null,
  image_url text,
  tags text[] not null default '{}',
  created_at timestamptz not null default now()
);

-- Ratings
create table if not exists ratings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  flavor_id uuid not null references flavors(id) on delete cascade,
  score smallint not null check (score >= 1 and score <= 5),
  created_at timestamptz not null default now(),
  unique(user_id, flavor_id)
);

-- Tried list
create table if not exists tried_list (
  user_id uuid not null references auth.users(id) on delete cascade,
  flavor_id uuid not null references flavors(id) on delete cascade,
  tried_at timestamptz not null default now(),
  primary key (user_id, flavor_id)
);

-- Enable RLS
alter table brands enable row level security;
alter table flavors enable row level security;
alter table ratings enable row level security;
alter table tried_list enable row level security;

-- Brands: public read
create policy "brands_public_read" on brands for select using (true);

-- Flavors: public read
create policy "flavors_public_read" on flavors for select using (true);

-- Ratings: public read, auth write own
create policy "ratings_public_read" on ratings for select using (true);
create policy "ratings_auth_insert" on ratings for insert with check (auth.uid() = user_id);
create policy "ratings_auth_update" on ratings for update using (auth.uid() = user_id);
create policy "ratings_auth_delete" on ratings for delete using (auth.uid() = user_id);

-- Tried list: auth own only
create policy "tried_list_auth_select" on tried_list for select using (auth.uid() = user_id);
create policy "tried_list_auth_insert" on tried_list for insert with check (auth.uid() = user_id);
create policy "tried_list_auth_delete" on tried_list for delete using (auth.uid() = user_id);
