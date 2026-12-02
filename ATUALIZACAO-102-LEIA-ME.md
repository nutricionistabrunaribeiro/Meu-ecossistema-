# Meu Ecossistema — v102

## Atualizações incluídas

### Dashboard — contadores
- Contadores com data anterior a hoje deixam de aparecer na faixa de contagem regressiva do Dashboard.
- Os registros não são apagados: permanecem no armazenamento e continuam disponíveis na área de contadores para consulta do histórico.
- A comparação considera a data local, sem converter o dia do evento para UTC.

### Minha Caneta — Minha Evolução
- Nova aba **Evolução**.
- Registro de peso com data livre, inclusive retroativa.
- Edição e exclusão dos registros de peso adicionados nesta aba.
- Os pesos já registrados no diário de sintomas também são incorporados ao gráfico e ao histórico; é possível corrigir ou remover somente o dado de peso sem excluir o registro de sintomas.
- Gráfico cronológico, indicador de variação entre primeiro e último registro e campo opcional para meta pessoal.
- Os dados novos ficam no JSON já sincronizado em `public.acompanhamento_caneta`, sem alterar a estrutura da tabela.

### Meu Treino
- Novo módulo em **Pessoal → Meu Treino**.
- Plano-base com quatro sessões semanais de aproximadamente 30 minutos.
- Exercícios sem equipamentos, usando peso corporal e apoio de parede/cadeira quando necessário.
- Registro de sessões concluídas com data (inclusive retroativa), duração e observação.
- Histórico, quantidade semanal/mensal e tempo acumulado no mês.

## Banco de dados e publicação
- Não há SQL novo para executar.
- A aba Minha Evolução utiliza a tabela `public.acompanhamento_caneta` já existente e mantém a proteção por usuário configurada anteriormente.
- Meu Treino salva seu histórico no armazenamento local deste navegador/aparelho nesta versão.
- Extraia o ZIP e substitua o `index.html` do repositório pelo arquivo incluído nesta pasta. Faça commit/push no GitHub e aguarde a publicação automática na Vercel.

## Integridade e limites
- Nenhum registro anterior de contador, aplicação ou sintomas é apagado por esta atualização.
- O módulo Minha Caneta continua sendo um diário de registros, sem cálculo ou recomendação de dose/intervalo.
- O plano de treino é um organizador geral de sessões, não uma prescrição individual. Respeite limites pessoais e orientações profissionais.
