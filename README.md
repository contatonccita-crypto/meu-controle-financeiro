# Meu Controle Financeiro — Etapa 5

Esta versão adiciona contas bancárias, saldos individuais, vínculo de lançamentos a contas e transferências entre contas.

## Ordem de instalação
1. Faça backup dos seis arquivos atuais do repositório.
2. Envie os arquivos atualizados deste pacote para a raiz do GitHub, substituindo os arquivos de mesmo nome.
3. No projeto Supabase já conectado ao aplicativo, abra SQL Editor e execute `supabase_etapa5_contas.sql`. A migração cria somente objetos `finance_*` e adiciona `account_id` opcional a `finance_transactions`; não apaga lançamentos antigos.
4. Em Integrations → Data API → Settings, exponha também as tabelas `finance_accounts` e `finance_transfers`. Mantenha RLS ativado.
5. Aguarde o GitHub Pages publicar, abra o aplicativo e pressione Ctrl+F5.

## Observação sobre lançamentos antigos
Lançamentos criados antes desta etapa ficam com `account_id` vazio. Eles continuam incluídos no saldo geral e aparecem como não vinculados; somente os lançamentos associados a uma conta entram no saldo individual. Você pode vinculá-los posteriormente com uma etapa de edição de lançamentos.

Não substitua `supabase-config.js` por chaves secretas. Ele deve conter somente a URL e a chave Publishable pública do mesmo projeto Supabase.
