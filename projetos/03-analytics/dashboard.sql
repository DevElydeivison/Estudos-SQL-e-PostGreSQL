WITH mensal AS (
 SELECT date_trunc('month',criado_em)::date AS mes,COUNT(*) AS pedidos,SUM(total) AS receita
 FROM loja.pedidos WHERE status='pago' GROUP BY 1
)
SELECT mes,pedidos,receita,SUM(receita) OVER(ORDER BY mes ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS acumulado,
 ROUND(100*receita/NULLIF(SUM(receita) OVER(),0),2) AS participacao_percentual
FROM mensal ORDER BY mes;

WITH cliente_vendas AS (
 SELECT c.id,c.nome,COALESCE(SUM(p.total) FILTER(WHERE p.status='pago'),0) AS receita
 FROM loja.clientes c LEFT JOIN loja.pedidos p ON p.cliente_id=c.id GROUP BY c.id,c.nome
)
SELECT nome,receita,DENSE_RANK() OVER(ORDER BY receita DESC) AS ranking FROM cliente_vendas ORDER BY ranking,nome;
