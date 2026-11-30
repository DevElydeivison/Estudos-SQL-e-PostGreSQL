-- Exercício 08: Calcule faturamento por mês
-- Explicação: Agregação temporal.
SELECT date_trunc('month',criado_em) AS mes,SUM(total) AS faturamento FROM loja.pedidos WHERE status='pago' GROUP BY 1 ORDER BY 1;
