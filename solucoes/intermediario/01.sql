-- Exercício 01: Liste pedidos com nome do cliente
-- Explicação: JOIN por chave estrangeira.
SELECT p.id,c.nome,p.total FROM loja.pedidos p JOIN loja.clientes c ON c.id=p.cliente_id ORDER BY p.id;
