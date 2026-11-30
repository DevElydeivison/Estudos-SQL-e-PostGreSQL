-- Exercício 14: Conte pedidos por status
-- Explicação: GROUP BY categórico.
SELECT status,COUNT(*) AS quantidade FROM loja.pedidos GROUP BY status ORDER BY status;
