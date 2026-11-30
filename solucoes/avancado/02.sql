-- Exercício 02: Encontre último pedido por cliente com janela
-- Explicação: CTE e janela.
WITH ranked AS (SELECT p.*,ROW_NUMBER() OVER(PARTITION BY cliente_id ORDER BY criado_em DESC,id DESC) AS rn FROM loja.pedidos p) SELECT cliente_id,id,criado_em FROM ranked WHERE rn=1;
