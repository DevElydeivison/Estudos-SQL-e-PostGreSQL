-- Em base pequena, Seq Scan é frequentemente a melhor escolha.
CREATE INDEX IF NOT EXISTS idx_pedidos_status_data ON loja.pedidos(status,criado_em);
ANALYZE loja.pedidos;
EXPLAIN (ANALYZE,BUFFERS) SELECT date_trunc('month',criado_em),SUM(total) FROM loja.pedidos WHERE status='pago' GROUP BY 1;
