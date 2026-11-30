-- Exercício 06: Encontre clientes com mais de um pedido
-- Explicação: HAVING filtra grupos.
SELECT c.nome,COUNT(*) AS total FROM loja.pedidos p JOIN loja.clientes c ON c.id=p.cliente_id GROUP BY c.id,c.nome HAVING COUNT(*)>1;
