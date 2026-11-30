-- Exercício 01: Numere pedidos do mais recente por cliente
-- Explicação: ROW_NUMBER particionado.
SELECT cliente_id,id,ROW_NUMBER() OVER(PARTITION BY cliente_id ORDER BY criado_em DESC,id DESC) AS rn FROM loja.pedidos;
