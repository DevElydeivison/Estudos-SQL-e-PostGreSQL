-- Exercício 04: Compare pedido com pedido anterior do mesmo cliente
-- Explicação: LAG retorna linha anterior.
SELECT cliente_id,id,total,LAG(total) OVER(PARTITION BY cliente_id ORDER BY criado_em,id) AS total_anterior FROM loja.pedidos;
