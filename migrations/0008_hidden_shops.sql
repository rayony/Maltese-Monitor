create table if not exists hidden_shops (
  shop_key text primary key,
  brand text not null,
  shop_name text not null,
  hidden_at timestamptz not null default now()
);
