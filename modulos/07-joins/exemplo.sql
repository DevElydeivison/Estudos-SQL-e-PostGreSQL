-- Relacionamentos e JOINs: execute em banco de estudo.
-- Consulta ou operação principal
SELECT c.nome, p.id, p.total FROM loja.clientes c LEFT JOIN loja.pedidos p ON p.cliente_id=c.id ORDER BY c.nome,p.id;

-- Variação para explorar o comportamento
SELECT c.nome FROM loja.clientes c WHERE NOT EXISTS (SELECT 1 FROM loja.pedidos p WHERE p.cliente_id=c.id);
