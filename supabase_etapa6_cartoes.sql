-- ETAPA 6 — Cartões de crédito, compras parceladas e faturas
-- Execute no mesmo projeto Supabase usado pelo Meu Controle Financeiro.
-- Cria somente objetos finance_*; não remove nem altera os lançamentos anteriores.

create table if not exists public.finance_cards (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  issuer text not null default '',
  brand text not null default 'Outro',
  last_four text not null default '',
  credit_limit numeric(14,2) not null check (credit_limit >= 0),
  closing_day integer not null check (closing_day between 1 and 31),
  due_day integer not null check (due_day between 1 and 31),
  created_at timestamptz not null default now()
);

create table if not exists public.finance_card_purchases (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  card_id uuid not null references public.finance_cards(id) on delete restrict,
  description text not null,
  category text not null default 'Outros',
  purchase_date date not null,
  total_amount numeric(14,2) not null check (total_amount > 0),
  installments_count integer not null check (installments_count between 1 and 48),
  created_at timestamptz not null default now()
);

create table if not exists public.finance_card_installments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  purchase_id uuid not null references public.finance_card_purchases(id) on delete cascade,
  card_id uuid not null references public.finance_cards(id) on delete restrict,
  installment_number integer not null check (installment_number > 0),
  due_date date not null,
  amount numeric(14,2) not null check (amount > 0),
  status text not null default 'pending' check (status in ('pending','paid')),
  paid_at timestamptz,
  created_at timestamptz not null default now(),
  unique (purchase_id, installment_number)
);

create index if not exists finance_cards_user_id_idx on public.finance_cards(user_id);
create index if not exists finance_card_purchases_user_id_idx on public.finance_card_purchases(user_id);
create index if not exists finance_card_purchases_card_id_idx on public.finance_card_purchases(card_id);
create index if not exists finance_card_installments_user_due_idx on public.finance_card_installments(user_id, due_date);
create index if not exists finance_card_installments_card_id_idx on public.finance_card_installments(card_id);

alter table public.finance_cards enable row level security;
alter table public.finance_card_purchases enable row level security;
alter table public.finance_card_installments enable row level security;

grant select, insert, update, delete on public.finance_cards to authenticated;
grant select, insert, update, delete on public.finance_card_purchases to authenticated;
grant select, insert, update, delete on public.finance_card_installments to authenticated;

-- Cartões: somente o titular pode consultar e administrar os próprios cartões.
drop policy if exists "finance cards select own" on public.finance_cards;
create policy "finance cards select own" on public.finance_cards for select to authenticated
using (user_id = (select auth.uid()));
drop policy if exists "finance cards insert own" on public.finance_cards;
create policy "finance cards insert own" on public.finance_cards for insert to authenticated
with check (user_id = (select auth.uid()));
drop policy if exists "finance cards update own" on public.finance_cards;
create policy "finance cards update own" on public.finance_cards for update to authenticated
using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
drop policy if exists "finance cards delete own" on public.finance_cards;
create policy "finance cards delete own" on public.finance_cards for delete to authenticated
using (user_id = (select auth.uid()));

-- Compras: valida que o cartão informado pertence ao usuário autenticado.
drop policy if exists "finance card purchases select own" on public.finance_card_purchases;
create policy "finance card purchases select own" on public.finance_card_purchases for select to authenticated
using (user_id = (select auth.uid()));
drop policy if exists "finance card purchases insert own" on public.finance_card_purchases;
create policy "finance card purchases insert own" on public.finance_card_purchases for insert to authenticated
with check (user_id = (select auth.uid()) and exists (
  select 1 from public.finance_cards c where c.id = card_id and c.user_id = (select auth.uid())
));
drop policy if exists "finance card purchases update own" on public.finance_card_purchases;
create policy "finance card purchases update own" on public.finance_card_purchases for update to authenticated
using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
drop policy if exists "finance card purchases delete own" on public.finance_card_purchases;
create policy "finance card purchases delete own" on public.finance_card_purchases for delete to authenticated
using (user_id = (select auth.uid()));

-- Parcelas: somente o titular pode consultar, criar, pagar ou remover suas parcelas.
drop policy if exists "finance card installments select own" on public.finance_card_installments;
create policy "finance card installments select own" on public.finance_card_installments for select to authenticated
using (user_id = (select auth.uid()));
drop policy if exists "finance card installments insert own" on public.finance_card_installments;
create policy "finance card installments insert own" on public.finance_card_installments for insert to authenticated
with check (user_id = (select auth.uid()) and exists (
  select 1 from public.finance_card_purchases p where p.id = purchase_id and p.user_id = (select auth.uid())
) and exists (
  select 1 from public.finance_cards c where c.id = card_id and c.user_id = (select auth.uid())
));
drop policy if exists "finance card installments update own" on public.finance_card_installments;
create policy "finance card installments update own" on public.finance_card_installments for update to authenticated
using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
drop policy if exists "finance card installments delete own" on public.finance_card_installments;
create policy "finance card installments delete own" on public.finance_card_installments for delete to authenticated
using (user_id = (select auth.uid()));

notify pgrst, 'reload schema';
