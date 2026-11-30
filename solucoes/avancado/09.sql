-- Exercício 09: Crie índice para consulta por cliente e data
-- Explicação: Índice composto tem ordem relevante.
CREATE INDEX IF NOT EXISTS idx_pedidos_cliente_data_ex ON loja.pedidos(cliente_id,criado_em DESC);
