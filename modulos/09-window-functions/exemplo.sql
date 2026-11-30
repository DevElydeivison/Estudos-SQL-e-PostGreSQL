-- Funções de janela: execute em banco de estudo.
-- Consulta ou operação principal
SELECT cliente_id,id,total, ROW_NUMBER() OVER(PARTITION BY cliente_id ORDER BY criado_em DESC,id DESC) AS posicao FROM loja.pedidos;

-- Variação para explorar o comportamento
SELECT id,total,SUM(total) OVER(ORDER BY criado_em,id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS acumulado FROM loja.pedidos;
