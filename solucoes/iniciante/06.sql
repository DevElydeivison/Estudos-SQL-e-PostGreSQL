-- Exercício 06: Calcule o preço médio dos produtos
-- Explicação: AVG ignora NULL.
SELECT ROUND(AVG(preco),2) AS preco_medio FROM loja.produtos;
