# Meu Controle Financeiro — Etapa 6: Cartões de crédito

## Arquivos
- `index.html` — tela de acesso.
- `dashboard.html` — painel com Categorias, Contas e Cartões.
- `supabase-config.js` — URL e chave Publishable do projeto atualmente conectado.
- `auth-guard.js` — proteção de sessão.
- `supabase_schema_financeiro.sql` — esquema inicial (não precisa executar novamente).
- `supabase_etapa5_contas.sql` — migração anterior de contas (não precisa executar novamente se a Etapa 5 já funciona).
- `supabase_etapa6_cartoes.sql` — migração desta etapa; executar uma vez no SQL Editor.

## Instalação
1. Faça backup dos arquivos atuais do repositório.
2. Extraia este ZIP e envie os arquivos para a raiz do mesmo repositório GitHub, substituindo os arquivos de mesmo nome. Não apague arquivos extras que já existam no repositório.
3. No Supabase do mesmo projeto usado pelo aplicativo, abra SQL Editor > New query, cole todo o conteúdo de `supabase_etapa6_cartoes.sql` e execute.
4. Em Integrations > Data API > Settings, exponha as três tabelas novas: `finance_cards`, `finance_card_purchases` e `finance_card_installments`. Mantenha expostas as tabelas financeiras das etapas anteriores e clique Save.
5. Aguarde a publicação do GitHub Pages e abra o aplicativo com Ctrl+F5.

## Recursos
- Cadastro de cartões com emissor, bandeira, últimos quatro dígitos, limite, fechamento e vencimento.
- Registro de compras à vista ou parceladas (1 a 48 vezes).
- Criação automática das parcelas nas faturas futuras, considerando dia de fechamento e vencimento.
- Consulta da fatura pelo mês selecionado no topo do painel.
- Marcação individual de parcelas como pagas.
- Limite disponível calculado a partir das parcelas ainda pendentes.

## Segurança e observações
- As três tabelas novas usam RLS e políticas que restringem cada registro ao usuário autenticado.
- Não desative RLS. Não informe número completo do cartão, senha ou CVV; o app guarda somente os últimos quatro dígitos.
- As compras de cartão e suas parcelas ficam no módulo de cartões e não são lançadas automaticamente como despesas em `finance_transactions`, para evitar duplicidade no saldo geral. Se quiser integrar pagamento de fatura ao saldo das contas, essa será uma melhoria posterior.
- O SQL usa `create table if not exists` e políticas `drop policy if exists` para permitir reexecução sem apagar registros existentes.
