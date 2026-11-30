-- Exercício 10: Inspecione plano de consulta por cliente
-- Explicação: Em dados pequenos Seq Scan pode ser melhor.
EXPLAIN (ANALYZE,BUFFERS) SELECT * FROM loja.pedidos WHERE cliente_id=1 ORDER BY criado_em DESC LIMIT 10;
