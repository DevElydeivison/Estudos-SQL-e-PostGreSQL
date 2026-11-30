-- Filtros, ordenação e paginação: execute em banco de estudo.
-- Consulta ou operação principal
SELECT titulo,preco FROM laboratorio_tipos WHERE preco BETWEEN 10 AND 100 ORDER BY preco DESC, id LIMIT 10;

-- Variação para explorar o comportamento
SELECT titulo FROM laboratorio_tipos WHERE titulo ILIKE '%cad%';
