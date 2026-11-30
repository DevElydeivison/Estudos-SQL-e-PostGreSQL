-- Exercício 06: Calcule participação percentual de cada pedido pago
-- Explicação: NULLIF previne divisão por zero.
SELECT id,total,ROUND(100*total/NULLIF(SUM(total) OVER(),0),2) AS percentual FROM loja.pedidos WHERE status='pago';
