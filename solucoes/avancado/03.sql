-- Exercício 03: Calcule receita acumulada de pedidos pagos
-- Explicação: Frame explícito.
SELECT id,criado_em,SUM(total) OVER(ORDER BY criado_em,id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS receita_acumulada FROM loja.pedidos WHERE status='pago';
