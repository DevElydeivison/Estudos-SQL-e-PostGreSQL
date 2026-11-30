-- Subconsultas e CTEs: execute em banco de estudo.
-- Consulta ou operação principal
WITH vendas AS (SELECT cliente_id,SUM(total) AS gasto FROM loja.pedidos WHERE status='pago' GROUP BY cliente_id) SELECT c.nome,COALESCE(v.gasto,0) FROM loja.clientes c LEFT JOIN vendas v ON v.cliente_id=c.id;

-- Variação para explorar o comportamento
SELECT nome FROM loja.clientes c WHERE EXISTS (SELECT 1 FROM loja.pedidos p WHERE p.cliente_id=c.id);
