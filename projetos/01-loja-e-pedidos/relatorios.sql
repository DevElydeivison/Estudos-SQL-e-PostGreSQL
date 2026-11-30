-- Receita real de pedidos pagos, sem duplicação por itens
SELECT SUM(total) AS receita FROM loja.pedidos WHERE status='pago';
-- Ranking de clientes por receita paga
SELECT c.nome,COALESCE(SUM(p.total) FILTER(WHERE p.status='pago'),0) AS gasto FROM loja.clientes c LEFT JOIN loja.pedidos p ON p.cliente_id=c.id GROUP BY c.id,c.nome ORDER BY gasto DESC;
-- Estoque e valor imobilizado
SELECT nome,estoque,preco,estoque*preco AS valor_estoque FROM loja.produtos ORDER BY valor_estoque DESC;
