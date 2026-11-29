# Meu Ecossistema — v100 | Minha Caneta

## O que entrou nesta versão
- Novo módulo **Minha Caneta** dentro de **Pessoal**.
- Cadastro das informações do tratamento conforme a prescrição/orientação profissional.
- Registro de cada aplicação: data, horário, medicamento, dose prescrita, dose aplicada, unidade, local, próxima data orientada e observações.
- Diário de sintomas e bem-estar: sintomas, intensidade percebida, duração, peso opcional, alimentação/hidratação e observações.
- Histórico em linha do tempo, com opção de excluir registros.
- Sincronização entre dispositivos pela conta autenticada no Supabase, com atualização em tempo real.

## Banco de dados
A tabela `public.acompanhamento_caneta` foi criada no projeto Supabase conectado ao Meu Ecossistema. RLS está habilitado, com política que restringe leitura e escrita ao próprio `auth.uid()`. Realtime também foi habilitado.

**Não é necessário executar SQL novamente.** O arquivo SQL de referência está incluído apenas para documentação.

## Publicação
1. Extraia o ZIP.
2. Use o arquivo `index.html` da pasta `Meu-Ecossistema-v100` para substituir o arquivo principal no repositório GitHub.
3. Faça commit/push e aguarde o deploy do Vercel.
4. Entre no Meu Ecossistema com a mesma conta e abra **Pessoal → Minha Caneta**.
5. Faça um registro de teste e confira se aparece ao abrir o módulo em outro dispositivo.

## Privacidade e limites
Os registros são dados pessoais de saúde. Eles são enviados apenas ao Supabase do projeto e protegidos por Row Level Security por usuário autenticado. Não compartilhe a conta nem credenciais do projeto.

Este módulo é um diário de registro, não é uma ferramenta médica. Não calcula, recomenda ou altera doses/intervalos. Os campos são para transcrever a prescrição e registrar o que ocorreu. Siga as orientações do profissional de saúde.
