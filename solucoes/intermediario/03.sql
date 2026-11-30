-- Exercício 03: Encontre clientes sem pedidos
-- Explicação: NOT EXISTS evita armadilha de NULL.
SELECT c.id,c.nome FROM loja.clientes c WHERE NOT EXISTS(SELECT 1 FROM loja.pedidos p WHERE p.cliente_id=c.id);
