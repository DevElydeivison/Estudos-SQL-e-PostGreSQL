-- Exercício 15: Crie função SQL para desconto
-- Explicação: Função pura pode ser IMMUTABLE.
CREATE OR REPLACE FUNCTION loja.desconto_ex(preco numeric,taxa numeric) RETURNS numeric LANGUAGE sql IMMUTABLE AS $$ SELECT ROUND(preco*(1-taxa/100),2) $$; SELECT loja.desconto_ex(200,10);
