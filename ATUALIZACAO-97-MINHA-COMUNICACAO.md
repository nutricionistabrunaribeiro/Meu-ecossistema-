# Atualização 97 — Minha Comunicação

Adiciona **Minha Comunicação** como uma área independente dentro de **Pessoal**, mantendo a navegação e o tema visual existentes.

## O que entrou

- Jornada inicial com 30 desafios progressivos de dicção, vocabulário, oratória e espontaneidade.
- Registro de conclusão dos desafios e indicador de progresso.
- Campo para registrar respostas escritas e receber feedback orientativo baseado em critérios objetivos simples (desenvolvimento, segmentação de ideias, conectores e exemplos).
- Gravação de áudio pelo microfone do navegador, envio ao Supabase Storage e histórico com reprodução, data e duração.
- Histórico de respostas e gravações vinculado à conta do usuário.
- Exercícios guiados para situações profissionais, reuniões, improviso e organização de ideias.

## Configuração obrigatória no Supabase

1. Abra o projeto Supabase usado pelo Meu Ecossistema.
2. Entre em **SQL Editor**.
3. Abra e execute `ATUALIZACAO-97-MINHA-COMUNICACAO.sql`.
4. Atualize o aplicativo e acesse **Pessoal → Minha Comunicação**.
5. Autorize o microfone quando iniciar a primeira gravação. A gravação requer HTTPS e navegador compatível.

O SQL cria a tabela `comunicacao_registros`, o bucket privado `comunicacao-audios` e políticas RLS para que cada conta leia, grave e exclua somente seus próprios registros e arquivos.

## Observações importantes

- Os áudios e registros são sincronizados pela conta Supabase; os links temporários de reprodução são renovados quando a área é carregada.
- O feedback automático atual avalia somente o texto digitado. Não afirma medir pronúncia, dicção, entonação ou qualidade vocal.
- Os exercícios guiados são roteiros locais. Uma avaliação conversacional generativa por IA dentro do aplicativo exigiria integração segura com um serviço de IA e configuração de backend/chaves; isso não foi ativado nesta atualização.
- Não há dados demonstrativos: a jornada começa sem registros.

## Arquivos

- `index.html` — aplicação completa, versão 97.
- `ATUALIZACAO-97-MINHA-COMUNICACAO.sql` — configuração do banco e armazenamento.
