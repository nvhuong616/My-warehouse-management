-- NGONMELI MANAGEMENT: Supabase schema
-- Chạy toàn bộ trong Supabase Dashboard > SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.products (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 sku text not null, name text not null, category text, unit text,
 stock numeric not null default 0 check (stock >= 0),
 min_stock numeric not null default 0 check (min_stock >= 0),
 cost_price numeric not null default 0, sale_price numeric not null default 0,
 location text, supplier_name text, storage_temp text, note text,
 created_at timestamptz not null default now(),
 unique(user_id, sku)
);
create table if not exists public.movements (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 product_id uuid not null references public.products(id) on delete cascade,
 type text not null check(type in ('in','sale','other_out','adjust')),
 quantity numeric not null check(quantity > 0),
 movement_date date not null default current_date,
 batch_info text, note text,
 created_at timestamptz not null default now()
);
create table if not exists public.damages (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 product_id uuid not null references public.products(id) on delete cascade,
 quantity numeric not null check(quantity > 0),
 reason text not null, report_date date not null default current_date,
 loss_value numeric not null default 0, action_taken text, note text,
 created_at timestamptz not null default now()
);
create table if not exists public.suppliers (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 name text not null, contact_person text, phone text,
 products_supplied text, terms text, note text,
 created_at timestamptz not null default now()
);
create table if not exists public.learnings (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 entry_date date not null default current_date, skill text not null,
 problem text, cause text, result text, lesson text,
 created_at timestamptz not null default now()
);
alter table public.products enable row level security;
alter table public.movements enable row level security;
alter table public.damages enable row level security;
alter table public.suppliers enable row level security;
alter table public.learnings enable row level security;
do $$ declare t text; begin
 foreach t in array array['products','movements','damages','suppliers','learnings'] loop
  execute format('drop policy if exists "user owns rows" on public.%I',t);
  execute format('create policy "user owns rows" on public.%I for all using (auth.uid() = user_id) with check (auth.uid() = user_id)',t);
 end loop;
end $$;
create index if not exists movements_user_date_idx on public.movements(user_id,movement_date desc);
create index if not exists damages_user_date_idx on public.damages(user_id,report_date desc);
