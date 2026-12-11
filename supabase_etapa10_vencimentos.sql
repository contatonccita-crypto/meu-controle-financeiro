-- ETAPA 10 — Contas a pagar e controle de vencimentos
-- Execute no SQL Editor do mesmo projeto Supabase. Cria somente finance_bills.
create table if not exists public.finance_bills (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 description text not null,
 amount numeric(14,2) not null check (amount > 0),
 due_date date not null,
 status text not null default 'pending' check (status in ('pending','paid')),
 paid_at timestamptz,
 created_at timestamptz not null default now()
);
create index if not exists finance_bills_user_due_idx on public.finance_bills(user_id,due_date);
alter table public.finance_bills enable row level security;
grant select,insert,update,delete on public.finance_bills to authenticated;
drop policy if exists "finance bills select own" on public.finance_bills;
create policy "finance bills select own" on public.finance_bills for select to authenticated using (user_id=(select auth.uid()));
drop policy if exists "finance bills insert own" on public.finance_bills;
create policy "finance bills insert own" on public.finance_bills for insert to authenticated with check (user_id=(select auth.uid()));
drop policy if exists "finance bills update own" on public.finance_bills;
create policy "finance bills update own" on public.finance_bills for update to authenticated using (user_id=(select auth.uid())) with check (user_id=(select auth.uid()));
drop policy if exists "finance bills delete own" on public.finance_bills;
create policy "finance bills delete own" on public.finance_bills for delete to authenticated using (user_id=(select auth.uid()));
notify pgrst, 'reload schema';
