# Meu Controle Financeiro — Etapa 9: Dashboard Geral

Esta atualização transforma a página inicial em um painel consolidado, consultando as tabelas já existentes no Supabase: transações, contas e transferências, cartões e parcelas, planejamento e categorias.

## O que aparece no painel
- Saldo consolidado das contas, incluindo saldos iniciais, movimentações vinculadas, transferências e lançamentos antigos sem conta.
- Faturas pendentes do mês e próximos vencimentos de parcelas nos 30 dias seguintes.
- Comparação entre receitas/despesas realizadas e planejadas no mês selecionado.
- Despesas por categoria e acompanhamento dos limites cadastrados.
- Últimos lançamentos e gráfico mensal já existente.

## Instalação
1. Substitua no GitHub apenas `dashboard.html` e `README.md` pelos arquivos deste pacote.
2. Mantenha `index.html`, `auth-guard.js`, `supabase-config.js` e os scripts SQL já instalados.
3. Faça Commit changes na branch `main`.
4. Abra o aplicativo e pressione Ctrl+F5.

## Supabase
Não é necessário executar SQL novo nem criar tabelas. O painel usa as tabelas existentes das Etapas 1 a 8 e respeita as políticas RLS do usuário autenticado. Se algum bloco não carregar, confira se a tabela correspondente está exposta na Data API.

## Observação
O painel não cria lançamentos. Transferências não entram como receita/despesa; parcelas de cartão são mostradas separadamente para evitar duplicidade com as transações. O saldo consolidado soma saldos iniciais, movimentações das contas e lançamentos antigos sem conta vinculada.
