-- Exercício 07: Liste quantidade vendida por produto em pedidos pagos
-- Explicação: JOIN múltiplo com filtro de status.
SELECT pr.nome,SUM(i.quantidade) AS unidades FROM loja.itens_pedido i JOIN loja.pedidos p ON p.id=i.pedido_id JOIN loja.produtos pr ON pr.id=i.produto_id WHERE p.status='pago' GROUP BY pr.id,pr.nome ORDER BY unidades DESC;
