-- Funções e PL/pgSQL: execute em banco de estudo.
-- Consulta ou operação principal
CREATE OR REPLACE FUNCTION loja.aplicar_desconto(valor numeric, percentual numeric) RETURNS numeric LANGUAGE sql IMMUTABLE AS $$ SELECT round(valor * (1 - percentual / 100),2) $$;

-- Variação para explorar o comportamento
SELECT loja.aplicar_desconto(100,15);
