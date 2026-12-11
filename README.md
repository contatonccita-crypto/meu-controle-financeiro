# Meu Controle Financeiro — Etapa 7: Planejamento financeiro

## Arquivos
- `index.html` — acesso ao aplicativo.
- `dashboard.html` — painel com as etapas anteriores e o módulo Planejamento.
- `supabase-config.js` — URL e chave Publishable do projeto conectado.
- `auth-guard.js` — proteção de sessão.
- `supabase_schema_financeiro.sql` — esquema inicial (não executar novamente).
- `supabase_etapa5_contas.sql` — migração de contas (não executar novamente).
- `supabase_etapa6_cartoes.sql` — migração de cartões (não executar novamente).
- `supabase_etapa7_planejamento.sql` — migração desta etapa; executar uma vez.

## Instalação
1. Faça backup dos arquivos atuais do repositório.
2. Extraia este ZIP e envie os arquivos para a raiz do mesmo repositório, substituindo arquivos de mesmo nome. Não apague arquivos extras.
3. No SQL Editor do mesmo projeto Supabase, execute todo o conteúdo de `supabase_etapa7_planejamento.sql`.
4. Em Integrations > Data API > Settings, exponha `finance_plans` e mantenha expostas as tabelas das etapas anteriores. Clique Save.
5. Aguarde o GitHub Pages publicar e abra o app com Ctrl+F5.

## Recursos
- Planejamento mensal de receitas e despesas por categoria.
- Metas mensais de economia.
- Comparação entre valores planejados e lançamentos reais do mês.
- Indicador do orçamento de despesas ainda disponível ou excedido.
- Edição por substituição: salvar novamente o mesmo tipo/categoria no mesmo mês atualiza o plano existente.
- Planejamento não cria lançamentos e não altera saldos.

## Segurança
`finance_plans` usa RLS e políticas que permitem ao usuário autenticado consultar e alterar somente os próprios registros. Não desative RLS.
