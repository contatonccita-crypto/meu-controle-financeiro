# Meu Controle Financeiro — pacote para publicação

## Arquivos
- `index.html`: tela de login, cadastro e recuperação de senha.
- `dashboard.html`: painel financeiro com leitura e gravação dos lançamentos em `finance_transactions`.
- `supabase-config.js`: URL do projeto e chave Publishable pública.
- `auth-guard.js`: verifica a sessão antes de abrir o painel.
- `supabase_schema_financeiro.sql`: estrutura das tabelas financeiras e políticas de acesso.

## Publicação no GitHub Pages
Envie os cinco arquivos acima para a raiz do repositório, substituindo os arquivos de mesmo nome. Não exclua outros arquivos do repositório.

## Supabase
O projeto configurado é `agendamento-ccn-plus`. O SQL cria/usa somente objetos com prefixo `finance_` e não altera as tabelas `processos` ou `agendamentos`.

A chave incluída é Publishable (pública). Nunca coloque chaves `sb_secret` ou `service_role` em arquivos publicados.
