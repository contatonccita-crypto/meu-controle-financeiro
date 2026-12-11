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


## Correção da Etapa 10 — Contas a pagar
Esta versão inclui uma seção própria **Contas a pagar**, separada das contas bancárias e dos lançamentos de despesas. Permite cadastrar descrição, valor e vencimento; classifica pendências como vencidas, vencem hoje e futuras; permite marcar como paga, reabrir ou excluir. O Dashboard também mostra os vencimentos cadastrados junto às faturas próximas.

A tabela `finance_bills` já é criada pelo arquivo `supabase_etapa10_vencimentos.sql`. Se esse SQL já foi executado e a tabela está exposta na Data API, não execute novamente. Substitua `dashboard.html` no GitHub pela versão deste pacote. Mantenha os demais arquivos e configurações atuais.

**Importante:** marcar uma conta como paga atualiza o controle de vencimentos, mas não lança uma despesa automaticamente. Para refletir o pagamento no saldo e nos relatórios, registre também a despesa em Transações, evitando lançamentos duplicados.
