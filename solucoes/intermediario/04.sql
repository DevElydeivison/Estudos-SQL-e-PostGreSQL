-- Exercício 04: Calcule total de pedidos por cliente
-- Explicação: COUNT(p.id) é zero quando não há pedido.
SELECT c.nome,COUNT(p.id) AS pedidos FROM loja.clientes c LEFT JOIN loja.pedidos p ON p.cliente_id=c.id GROUP BY c.id,c.nome ORDER BY pedidos DESC,c.nome;
