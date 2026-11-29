# Atualização 98 — Planner, Desafio 31 dias, Clientes e Minha Comunicação

Base: versão 97. Esta atualização preserva o restante do aplicativo e acrescenta:

## 1. Desafio de 31 dias
- Nova aba dentro de Meu Planejamento.
- 31 desafios distribuídos entre trabalho, dinheiro, corpo, mente, relacionamentos, casa e autocuidado.
- Calendário com marcação individual, progresso percentual e anotação por dia.
- O desafio abre no dia 1 fora de dezembro e acompanha o dia do mês durante dezembro.

## 2. Planner semanal
- Nova aba dentro de Meu Planejamento.
- Visão de segunda a domingo, navegação entre semanas, data, horário e área.
- Inclusão, conclusão e exclusão de tarefas.
- Resumo mensal de tarefas.
- Os registros são guardados no armazenamento local do navegador/dispositivo.

## 3. Tela do cliente — asseio
- Ações reorganizadas em grade de duas colunas.
- Relatório pronto com ações de visualizar, baixar e compartilhar em layout responsivo.
- Colaboradores e histórico mensal em painéis separados, com melhor espaçamento em telas estreitas.
- Funcionalidades e dados existentes preservados.

## 4. Minha Comunicação sem SQL obrigatório
- Se a tabela/bucket Supabase não estiverem disponíveis, a área entra automaticamente em modo local.
- Respostas e conclusões ficam no armazenamento local do navegador.
- Áudios ficam no IndexedDB do navegador.
- Se a integração Supabase já estiver configurada, o aplicativo continua tentando sincronizar pela nuvem.

## Importante sobre o modo local
O modo local elimina a necessidade de executar o SQL apenas para começar a usar Minha Comunicação, mas os dados locais não sincronizam entre celular e computador e podem ser perdidos se os dados do navegador forem apagados. Para sincronização entre dispositivos, será necessária uma integração em nuvem/backend.

## Publicação
Substitua o `index.html` atual pelo arquivo desta versão no repositório GitHub e aguarde a publicação no Vercel. Não é necessário executar o SQL da atualização 97 para usar o modo local da Comunicação.
