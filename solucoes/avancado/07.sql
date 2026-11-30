-- Exercício 07: Calcule média móvel de três pedidos pagos
-- Explicação: Janela móvel por linhas.
SELECT id,ROUND(AVG(total) OVER(ORDER BY criado_em,id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS media_movel FROM loja.pedidos WHERE status='pago';
