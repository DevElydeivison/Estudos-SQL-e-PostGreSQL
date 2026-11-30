-- Exercício 15: Liste pedidos feitos em março de 2026
-- Explicação: Intervalo semiaberto evita problemas com horário.
SELECT id,criado_em FROM loja.pedidos WHERE criado_em >= TIMESTAMPTZ '2026-03-01 00:00+00' AND criado_em < TIMESTAMPTZ '2026-04-01 00:00+00';
