-- Exercício 13: Encontre último pedido de cada cliente
-- Explicação: MAX ignora NULL.
SELECT c.nome,MAX(p.criado_em) AS ultimo_pedido FROM loja.clientes c LEFT JOIN loja.pedidos p ON p.cliente_id=c.id GROUP BY c.id,c.nome;
