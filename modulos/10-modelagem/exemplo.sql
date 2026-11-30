-- Modelagem e normalização: execute em banco de estudo.
-- Consulta ou operação principal
CREATE TABLE IF NOT EXISTS laboratorio_categorias (id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,nome text NOT NULL UNIQUE);

-- Variação para explorar o comportamento
ALTER TABLE laboratorio_tipos ADD COLUMN IF NOT EXISTS categoria_id bigint REFERENCES laboratorio_categorias(id);
