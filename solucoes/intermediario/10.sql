-- Exercício 10: Mostre categorias e total de produtos
-- Explicação: Inclua categorias vazias.
SELECT cat.nome,COUNT(pr.id) AS produtos FROM loja.categorias cat LEFT JOIN loja.produtos pr ON pr.categoria_id=cat.id GROUP BY cat.id,cat.nome ORDER BY cat.nome;
