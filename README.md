# Meu Controle Financeiro — conexão com agendamento-ccn-plus

## Conexão
O arquivo `supabase-config.js` já está preenchido com a URL e a chave pública do projeto Supabase `agendamento-ccn-plus`, compartilhadas anteriormente.

## Preservação do projeto existente
O SQL deste pacote cria somente:
- `finance_profiles`
- `finance_transactions`
- `finance_categories`
- função e trigger `handle_new_finance_user` / `on_finance_user_created`

Não altera nem apaga `processos` ou `agendamentos`.

## Próximo passo no Supabase
1. Abra o projeto `agendamento-ccn-plus`.
2. Entre em SQL Editor.
3. Abra `supabase_schema_financeiro.sql`.
4. Cole o conteúdo e execute.
5. Depois, publique estes arquivos em hospedagem HTTPS e teste o cadastro/login.

## Arquivos
- `index.html`: login, cadastro e recuperação de senha.
- `dashboard.html`: painel inicial.
- `supabase-config.js`: conexão com Supabase.
- `auth-guard.js`: exige sessão válida e carrega o perfil financeiro.
- `supabase_schema_financeiro.sql`: tabelas e regras de acesso isoladas.

## Segurança
- A chave incluída é a chave pública publishable/anon, apropriada para o navegador.
- Nunca use nem publique `service_role`.
- As tabelas financeiras usam Row Level Security e vinculam cada registro ao usuário autenticado.
- O perfil começa como `user`. A promoção a `admin` deve ser feita no SQL Editor, pelo proprietário do projeto.
- Login e autenticação usam o serviço Auth do projeto selecionado; usuários Auth já existentes nesse projeto fazem parte do mesmo conjunto de contas. Os dados financeiros ficam em tabelas separadas.

## Observação
O formulário de login está conectado ao Supabase Auth. O dashboard ainda é uma primeira tela demonstrativa; os formulários de movimentação serão conectados à tabela `finance_transactions` na próxima etapa.
