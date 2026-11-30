-- Exercício 08: Encontre os dois produtos mais caros por categoria
-- Explicação: Top N por grupo.
WITH ranked AS (SELECT p.*,ROW_NUMBER() OVER(PARTITION BY categoria_id ORDER BY preco DESC,id) AS rn FROM loja.produtos p) SELECT categoria_id,nome,preco FROM ranked WHERE rn<=2;
