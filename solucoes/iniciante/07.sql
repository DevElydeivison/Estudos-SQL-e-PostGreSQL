-- Exercício 07: Liste produtos cujo nome contém a letra o
-- Explicação: ILIKE ignora caixa.
SELECT nome FROM loja.produtos WHERE nome ILIKE '%o%';
