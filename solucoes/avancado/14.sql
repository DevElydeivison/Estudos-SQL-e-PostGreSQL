-- Exercício 14: Calcule receita e quantidade em uma consulta
-- Explicação: FILTER em agregados.
SELECT COUNT(*) FILTER(WHERE status='pago') AS pagos,COALESCE(SUM(total) FILTER(WHERE status='pago'),0) AS receita,COUNT(*) FILTER(WHERE status='cancelado') AS cancelados FROM loja.pedidos;
