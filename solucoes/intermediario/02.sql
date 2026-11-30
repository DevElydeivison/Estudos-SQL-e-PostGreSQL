-- Exercício 02: Mostre clientes mesmo sem pedidos
-- Explicação: LEFT JOIN preserva clientes.
SELECT c.nome,p.id AS pedido_id FROM loja.clientes c LEFT JOIN loja.pedidos p ON p.cliente_id=c.id ORDER BY c.id,p.id;
