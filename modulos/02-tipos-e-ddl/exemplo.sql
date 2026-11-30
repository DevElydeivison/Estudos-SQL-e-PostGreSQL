-- Tipos e definição de estruturas: execute em banco de estudo.
-- Consulta ou operação principal
CREATE TABLE IF NOT EXISTS laboratorio_tipos (id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY, titulo text NOT NULL, preco numeric(12,2) CHECK(preco >= 0), criado_em timestamptz NOT NULL DEFAULT now());

-- Variação para explorar o comportamento
SELECT column_name,data_type FROM information_schema.columns WHERE table_name = 'laboratorio_tipos';
