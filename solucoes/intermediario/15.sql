-- Exercício 15: Encontre produtos nunca pedidos
-- Explicação: Antijoin via NOT EXISTS.
SELECT pr.id,pr.nome FROM loja.produtos pr WHERE NOT EXISTS(SELECT 1 FROM loja.itens_pedido i WHERE i.produto_id=pr.id);
