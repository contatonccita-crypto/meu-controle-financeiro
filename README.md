# Meu Controle Financeiro — Etapa 4

Esta versão mantém o login e o painel conectado ao Supabase e acrescenta o gerenciamento de categorias com limite mensal.

## Arquivos
- `index.html`: login e cadastro; o link de confirmação agora retorna para `dashboard.html` dentro da pasta do aplicativo.
- `dashboard.html`: painel, lançamentos e gerenciamento de categorias/limites.
- `supabase-config.js`: URL e chave Publishable do projeto Supabase atualmente usado.
- `auth-guard.js`: proteção de sessão e leitura do perfil.
- `supabase_schema_financeiro.sql`: estrutura e políticas RLS das tabelas financeiras.

## Publicação
Envie os arquivos para a raiz do repositório GitHub, substituindo os arquivos com o mesmo nome. Não exclua outros arquivos do repositório.

## Supabase
A tabela `finance_categories` já faz parte do schema e deve estar exposta na Data API, com RLS ativado. Não desative RLS.

O limite mensal é comparado com os lançamentos de despesa do usuário na categoria e no mês selecionado. Excluir uma categoria não apaga os lançamentos antigos.
