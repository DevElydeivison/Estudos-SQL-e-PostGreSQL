-- Exercício 14: Classifique produtos como caro ou acessível
-- Explicação: CASE retorna expressão condicional.
SELECT nome,CASE WHEN preco >= 200 THEN 'caro' ELSE 'acessível' END AS classe FROM loja.produtos;
