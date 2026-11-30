-- Agregações e GROUP BY: execute em banco de estudo.
-- Consulta ou operação principal
SELECT date_trunc('day',criado_em)::date AS dia, COUNT(*) AS itens, SUM(preco) AS total FROM laboratorio_tipos GROUP BY 1 ORDER BY 1;

-- Variação para explorar o comportamento
SELECT COUNT(*) FILTER (WHERE preco >= 100) AS caros FROM laboratorio_tipos;
