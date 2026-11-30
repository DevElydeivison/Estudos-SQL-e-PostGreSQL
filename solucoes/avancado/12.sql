-- Exercício 12: Atualize estoque sem permitir valor negativo
-- Explicação: ROLLBACK torna exercício seguro.
BEGIN; UPDATE loja.produtos SET estoque=estoque-2 WHERE id=1 AND estoque>=2 RETURNING id,estoque; ROLLBACK;
