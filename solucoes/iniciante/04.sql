-- Exercício 04: Exiba os três produtos mais caros
-- Explicação: Ordenação antes do limite.
SELECT nome,preco FROM loja.produtos ORDER BY preco DESC,id LIMIT 3;
