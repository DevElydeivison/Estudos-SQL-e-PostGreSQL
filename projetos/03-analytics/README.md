# Projeto 3 — Analytics de vendas

**Objetivo:** gerar métricas de receita mensal, participação e ranking usando SQL analítico.

## Execução

Após carregar `setup`, execute `dashboard.sql` e depois `explain.sql`.

## Critérios de aceite

- Excluir cancelados e pendentes do faturamento.
- Ordenar métricas temporais cronologicamente.
- Explicar impacto de janelas, agregações e índices.
- Documentar diferença entre plano estimado e real; evitar conclusões de performance em amostra minúscula.

## Evolução

Crie uma materialized view, estratégia de refresh e uma massa de dados grande para benchmarks reprodutíveis.
