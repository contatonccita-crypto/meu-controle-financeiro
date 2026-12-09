-- Meu Controle Financeiro
-- Execute no SQL Editor do projeto agendamento-ccn-plus.
-- Este script cria apenas objetos com prefixo finance_.
-- NÃO altera public.processos, public.agendamentos nem remove dados existentes.

create extension if not exists pgcrypto;

create table if not exists public.finance_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default '',
  role text not null default 'user' check (role in ('admin','user')),
  created_at timestamptz not null default now()
);

create or replace function public.handle_new_finance_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.finance_profiles (id, display_name, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'display_name', split_part(new.email, '@', 1)),
    'user'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_finance_user_created on auth.users;
create trigger on_finance_user_created
after insert on auth.users
for each row execute procedure public.handle_new_finance_user();

create table if not exists public.finance_transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('income','expense')),
  description text not null,
  amount numeric(14,2) not null check (amount > 0),
  category text,
  transaction_date date not null default current_date,
  created_at timestamptz not null default now()
);

create table if not exists public.finance_categories (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  kind text not null check (kind in ('income','expense','both')),
  monthly_limit numeric(14,2),
  created_at timestamptz not null default now(),
  unique (user_id, name, kind)
);

alter table public.finance_profiles enable row level security;
alter table public.finance_transactions enable row level security;
alter table public.finance_categories enable row level security;

-- Perfil: usuário pode consultar o próprio perfil.
drop policy if exists "finance profile read own" on public.finance_profiles;
create policy "finance profile read own"
on public.finance_profiles for select
to authenticated
using (id = (select auth.uid()));

-- Usuário pode alterar somente display_name; role não pode ser promovido pelo navegador.
drop policy if exists "finance profile update own" on public.finance_profiles;
create policy "finance profile update own"
on public.finance_profiles for update
to authenticated
using (id = (select auth.uid()))
with check (id = (select auth.uid()));

revoke update on public.finance_profiles from authenticated;
grant update (display_name) on public.finance_profiles to authenticated;

-- Lançamentos: cada usuário acessa apenas os próprios dados.
drop policy if exists "finance transactions select own" on public.finance_transactions;
create policy "finance transactions select own"
on public.finance_transactions for select
to authenticated
using (user_id = (select auth.uid()));

drop policy if exists "finance transactions insert own" on public.finance_transactions;
create policy "finance transactions insert own"
on public.finance_transactions for insert
to authenticated
with check (user_id = (select auth.uid()));

drop policy if exists "finance transactions update own" on public.finance_transactions;
create policy "finance transactions update own"
on public.finance_transactions for update
to authenticated
using (user_id = (select auth.uid()))
with check (user_id = (select auth.uid()));

drop policy if exists "finance transactions delete own" on public.finance_transactions;
create policy "finance transactions delete own"
on public.finance_transactions for delete
to authenticated
using (user_id = (select auth.uid()));

-- Categorias: cada usuário acessa apenas as próprias categorias.
drop policy if exists "finance categories select own" on public.finance_categories;
create policy "finance categories select own"
on public.finance_categories for select
to authenticated
using (user_id = (select auth.uid()));

drop policy if exists "finance categories insert own" on public.finance_categories;
create policy "finance categories insert own"
on public.finance_categories for insert
to authenticated
with check (user_id = (select auth.uid()));

drop policy if exists "finance categories update own" on public.finance_categories;
create policy "finance categories update own"
on public.finance_categories for update
to authenticated
using (user_id = (select auth.uid()))
with check (user_id = (select auth.uid()));

drop policy if exists "finance categories delete own" on public.finance_categories;
create policy "finance categories delete own"
on public.finance_categories for delete
to authenticated
using (user_id = (select auth.uid()));

-- Após criar sua conta, torne-a administradora pelo SQL Editor.
-- Substitua pelo e-mail da sua conta:
-- update public.finance_profiles fp
-- set role = 'admin'
-- from auth.users u
-- where fp.id = u.id and u.email = 'SEU_EMAIL_AQUI';

-- Verificação opcional das tabelas criadas:
-- select table_name from information_schema.tables
-- where table_schema = 'public' and table_name like 'finance_%';
