-- Exercício 11: Crie view de vendas por cliente
-- Explicação: View encapsula consulta.
CREATE OR REPLACE VIEW loja.v_vendas_clientes_ex AS SELECT cliente_id,SUM(total) AS total FROM loja.pedidos WHERE status='pago' GROUP BY cliente_id; SELECT * FROM loja.v_vendas_clientes_ex;
