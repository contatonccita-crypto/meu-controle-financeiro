-- ETAPA 5 — Contas bancárias e transferências
-- Execute no SQL Editor do MESMO projeto Supabase conectado ao aplicativo.
-- Esta migração cria apenas objetos finance_* e não apaga lançamentos existentes.

create table if not exists public.finance_accounts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  institution text not null default '',
  account_type text not null default 'checking'
    check (account_type in ('checking','savings','cash','investment','other')),
  opening_balance numeric(14,2) not null default 0,
  created_at timestamptz not null default now()
);

alter table public.finance_transactions
  add column if not exists account_id uuid references public.finance_accounts(id) on delete set null;

create table if not exists public.finance_transfers (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  from_account_id uuid not null references public.finance_accounts(id) on delete restrict,
  to_account_id uuid not null references public.finance_accounts(id) on delete restrict,
  amount numeric(14,2) not null check (amount > 0),
  transfer_date date not null default current_date,
  description text not null default 'Transferência entre contas',
  created_at timestamptz not null default now(),
  constraint finance_transfers_different_accounts check (from_account_id <> to_account_id)
);

create index if not exists finance_accounts_user_id_idx on public.finance_accounts(user_id);
create index if not exists finance_transactions_account_id_idx on public.finance_transactions(account_id);
create index if not exists finance_transfers_user_id_idx on public.finance_transfers(user_id);

alter table public.finance_accounts enable row level security;
alter table public.finance_transfers enable row level security;

-- Permissões SQL para a API; RLS limita cada linha ao usuário autenticado.
grant select, insert, update, delete on public.finance_accounts to authenticated;
grant select, insert, update, delete on public.finance_transfers to authenticated;
grant select, insert, update on public.finance_transactions to authenticated;

-- Contas próprias
drop policy if exists "finance accounts select own" on public.finance_accounts;
create policy "finance accounts select own" on public.finance_accounts
  for select to authenticated using (user_id = (select auth.uid()));
drop policy if exists "finance accounts insert own" on public.finance_accounts;
create policy "finance accounts insert own" on public.finance_accounts
  for insert to authenticated with check (user_id = (select auth.uid()));
drop policy if exists "finance accounts update own" on public.finance_accounts;
create policy "finance accounts update own" on public.finance_accounts
  for update to authenticated using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));
drop policy if exists "finance accounts delete own" on public.finance_accounts;
create policy "finance accounts delete own" on public.finance_accounts
  for delete to authenticated using (user_id = (select auth.uid()));

-- Transferências próprias e validação de titularidade das duas contas.
drop policy if exists "finance transfers select own" on public.finance_transfers;
create policy "finance transfers select own" on public.finance_transfers
  for select to authenticated using (user_id = (select auth.uid()));
drop policy if exists "finance transfers insert own" on public.finance_transfers;
create policy "finance transfers insert own" on public.finance_transfers
  for insert to authenticated with check (
    user_id = (select auth.uid())
    and exists (select 1 from public.finance_accounts a where a.id = from_account_id and a.user_id = (select auth.uid()))
    and exists (select 1 from public.finance_accounts a where a.id = to_account_id and a.user_id = (select auth.uid()))
  );
drop policy if exists "finance transfers update own" on public.finance_transfers;
create policy "finance transfers update own" on public.finance_transfers
  for update to authenticated using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));
drop policy if exists "finance transfers delete own" on public.finance_transfers;
create policy "finance transfers delete own" on public.finance_transfers
  for delete to authenticated using (user_id = (select auth.uid()));

-- Atualiza o cache de esquema da Data API.
notify pgrst, 'reload schema';
