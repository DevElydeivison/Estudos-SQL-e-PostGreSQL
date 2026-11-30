-- Otimização e observabilidade: execute em banco de estudo.
-- Consulta ou operação principal
EXPLAIN SELECT c.nome,COUNT(p.id) FROM loja.clientes c LEFT JOIN loja.pedidos p ON p.cliente_id=c.id GROUP BY c.id;

-- Variação para explorar o comportamento
SELECT relname,n_live_tup,n_dead_tup FROM pg_stat_user_tables ORDER BY n_dead_tup DESC LIMIT 10;
