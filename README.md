# Meu Controle Financeiro — Etapa 8: Relatórios

Esta atualização adiciona relatórios de receitas e despesas por período, resumo por categoria, lista detalhada e exportação CSV compatível com Excel.

## Instalação
1. Substitua no GitHub os arquivos `dashboard.html` e `README.md` pelos desta versão. Os demais arquivos do repositório devem ser mantidos.
2. Faça Commit changes na branch `main`.
3. Atualize o site com Ctrl+F5.

## Supabase
Não é necessário executar SQL novo nem criar tabelas. Os relatórios usam os lançamentos já existentes em `finance_transactions` e respeitam as políticas RLS do usuário autenticado.

## Observação
O relatório soma somente receitas e despesas registradas em Transações. Compras parceladas e faturas de cartão permanecem na seção Cartões, evitando somar novamente as compras como despesas de caixa.
