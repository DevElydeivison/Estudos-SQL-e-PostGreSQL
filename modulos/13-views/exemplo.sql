-- Views e materialized views: execute em banco de estudo.
-- Consulta ou operação principal
CREATE OR REPLACE VIEW loja.v_resumo_pedidos AS SELECT cliente_id,COUNT(*) AS quantidade,SUM(total) AS total FROM loja.pedidos GROUP BY cliente_id;

-- Variação para explorar o comportamento
SELECT * FROM loja.v_resumo_pedidos ORDER BY total DESC;
