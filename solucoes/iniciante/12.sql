-- Exercício 12: Encontre produtos entre 80 e 200
-- Explicação: BETWEEN inclui extremos.
SELECT nome,preco FROM loja.produtos WHERE preco BETWEEN 80 AND 200 ORDER BY preco;
