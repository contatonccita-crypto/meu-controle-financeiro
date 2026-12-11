# Meu Controle Financeiro — Etapa 10: Contas e vencimentos

## Novidades
- Separa contas vencidas, que vencem hoje e próximas contas.
- Permite cadastrar contas a pagar com descrição, valor e vencimento.
- Permite marcar contas cadastradas e parcelas de cartão como pagas.
- A lista deixa de usar exemplos fixos e passa a consultar dados reais do usuário.

## Instalação
1. Execute `supabase_etapa10_vencimentos.sql` no SQL Editor do projeto Supabase já conectado.
2. Em Integrations > Data API, exponha a tabela `finance_bills` (seção Exposed tables) e salve.
3. No GitHub, substitua somente `dashboard.html` e `README.md` e adicione `supabase_etapa10_vencimentos.sql`.
4. Faça Commit changes e atualize o site com Ctrl+F5.

Não substitua `supabase-config.js`, `auth-guard.js`, nem os SQLs das etapas anteriores. O script cria somente `finance_bills`, com RLS por usuário, e não altera dados existentes.
