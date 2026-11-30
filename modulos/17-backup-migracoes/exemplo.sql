-- Backup, restore e migrações: execute em banco de estudo.
-- Consulta ou operação principal
SELECT current_setting('server_version') AS versao;

-- Variação para explorar o comportamento
SELECT pg_size_pretty(pg_database_size(current_database())) AS tamanho;
