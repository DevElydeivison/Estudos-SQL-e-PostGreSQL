-- Exercício 05: Classifique clientes por faturamento pago
-- Explicação: DENSE_RANK preserva empates.
WITH vendas AS (SELECT cliente_id,SUM(total) AS total FROM loja.pedidos WHERE status='pago' GROUP BY cliente_id) SELECT cliente_id,total,DENSE_RANK() OVER(ORDER BY total DESC) AS posicao FROM vendas;
