-- Exercício 09: Liste produtos acima do preço médio
-- Explicação: Subconsulta escalar.
SELECT nome,preco FROM loja.produtos WHERE preco>(SELECT AVG(preco) FROM loja.produtos) ORDER BY preco;
