-- Exercício 10: Encontre o menor e maior preço
-- Explicação: Múltiplas agregações.
SELECT MIN(preco) AS minimo,MAX(preco) AS maximo FROM loja.produtos;
