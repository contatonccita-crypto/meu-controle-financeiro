-- ETAPA 7 — Planejamento financeiro mensal
-- Executar uma vez no mesmo projeto Supabase do Meu Controle Financeiro.
-- Cria somente finance_plans; não altera nem apaga lançamentos existentes.

create table if not exists public.finance_plans (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  plan_month date not null,
  plan_type text not null check (plan_type in ('income','expense','saving')),
  category text not null default '',
  planned_amount numeric(14,2) not null check (planned_amount > 0),
  notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint finance_plans_month_start check (extract(day from plan_month) = 1),
  constraint finance_plans_owner_month_type_category_unique unique (user_id, plan_month, plan_type, category)
);

create index if not exists finance_plans_user_month_idx on public.finance_plans(user_id, plan_month);
alter table public.finance_plans enable row level security;
grant select, insert, update, delete on public.finance_plans to authenticated;

drop policy if exists "finance plans select own" on public.finance_plans;
create policy "finance plans select own" on public.finance_plans for select to authenticated
using (user_id = (select auth.uid()));
drop policy if exists "finance plans insert own" on public.finance_plans;
create policy "finance plans insert own" on public.finance_plans for insert to authenticated
with check (user_id = (select auth.uid()));
drop policy if exists "finance plans update own" on public.finance_plans;
create policy "finance plans update own" on public.finance_plans for update to authenticated
using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
drop policy if exists "finance plans delete own" on public.finance_plans;
create policy "finance plans delete own" on public.finance_plans for delete to authenticated
using (user_id = (select auth.uid()));

notify pgrst, 'reload schema';
