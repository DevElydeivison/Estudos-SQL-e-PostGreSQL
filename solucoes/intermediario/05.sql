-- Exercício 05: Calcule receita dos pedidos pagos
-- Explicação: Exclua pedidos cancelados/pendentes.
SELECT SUM(total) AS receita FROM loja.pedidos WHERE status='pago';
