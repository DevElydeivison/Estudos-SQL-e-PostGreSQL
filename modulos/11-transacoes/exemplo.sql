-- ACID, isolamento e concorrência: execute em banco de estudo.
-- Consulta ou operação principal
BEGIN; UPDATE loja.produtos SET estoque=estoque-1 WHERE id=1 AND estoque>0 RETURNING estoque; ROLLBACK;

-- Variação para explorar o comportamento
SHOW transaction_isolation;
