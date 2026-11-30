-- Exercício 12: Calcule ticket médio dos pedidos pagos
-- Explicação: Ticket por pedido, não por item.
SELECT ROUND(AVG(total),2) AS ticket_medio FROM loja.pedidos WHERE status='pago';
