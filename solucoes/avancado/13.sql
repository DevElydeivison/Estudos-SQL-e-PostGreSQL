-- Exercício 13: Audite pedidos cujo total difere dos itens
-- Explicação: Verifique invariantes financeiras.
SELECT p.id,p.total,COALESCE(SUM(i.quantidade*i.preco_unitario),0) AS soma_itens FROM loja.pedidos p LEFT JOIN loja.itens_pedido i ON i.pedido_id=p.id GROUP BY p.id,p.total HAVING p.total<>COALESCE(SUM(i.quantidade*i.preco_unitario),0);
