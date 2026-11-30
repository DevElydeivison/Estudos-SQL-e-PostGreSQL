-- Funções e expressões: execute em banco de estudo.
-- Consulta ou operação principal
SELECT titulo, CASE WHEN preco >= 100 THEN 'premium' ELSE 'comum' END AS faixa FROM laboratorio_tipos;

-- Variação para explorar o comportamento
SELECT date_trunc('month', now()) AS mes, COALESCE(NULL::text,'sem valor') AS exemplo;
