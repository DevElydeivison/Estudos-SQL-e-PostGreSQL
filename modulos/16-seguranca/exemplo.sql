-- Papéis, privilégios e segurança: execute em banco de estudo.
-- Consulta ou operação principal
SELECT current_user, session_user;

-- Variação para explorar o comportamento
SELECT grantee,privilege_type FROM information_schema.role_table_grants WHERE table_schema='loja';
