-- Exercício 08: Mostre pedidos pagos
-- Explicação: Filtro textual exato.
SELECT id,cliente_id,total FROM loja.pedidos WHERE status='pago';
