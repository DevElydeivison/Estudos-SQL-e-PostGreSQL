-- Índices e planos de execução: execute em banco de estudo.
-- Consulta ou operação principal
CREATE INDEX IF NOT EXISTS idx_pedidos_cliente_data ON loja.pedidos(cliente_id,criado_em DESC);

-- Variação para explorar o comportamento
EXPLAIN (ANALYZE,BUFFERS) SELECT * FROM loja.pedidos WHERE cliente_id=1 ORDER BY criado_em DESC LIMIT 10;
