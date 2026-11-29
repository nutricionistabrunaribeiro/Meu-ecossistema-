# Atualização 99 — Sincronização da contagem regressiva

- Contadores pessoais passam a ser armazenados na tabela `public.ecossistema_contadores` do Supabase, vinculados ao usuário autenticado.
- Ao entrar no aplicativo, os contadores locais são combinados com os registros da nuvem para preservar os dados já cadastrados no celular.
- Alterações são enviadas automaticamente ao Supabase e recebidas nos outros dispositivos por Supabase Realtime.
- A sincronização é individual por conta; os registros de um usuário não ficam visíveis para outros.

A tabela e suas políticas RLS já foram criadas no projeto Supabase conectado e verificadas. O arquivo SQL incluído documenta a estrutura aplicada.

## Publicação
Substitua o `index.html` no GitHub pelo arquivo deste pacote e aguarde o deploy do Vercel. Depois, abra o app no celular e no computador usando a mesma conta.
