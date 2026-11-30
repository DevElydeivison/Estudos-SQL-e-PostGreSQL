-- Exercício 11: Exiba valor vendido por cidade
-- Explicação: Agrupamento após join.
SELECT c.cidade,SUM(p.total) AS faturamento FROM loja.pedidos p JOIN loja.clientes c ON c.id=p.cliente_id WHERE p.status='pago' GROUP BY c.cidade ORDER BY faturamento DESC;
