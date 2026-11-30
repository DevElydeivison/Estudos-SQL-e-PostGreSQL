-- JSONB e dados semiestruturados: execute em banco de estudo.
-- Consulta ou operação principal
SELECT '{"perfil":{"cidade":"Recife"}}'::jsonb #>> '{perfil,cidade}' AS cidade;

-- Variação para explorar o comportamento
SELECT jsonb_build_object('linguagem','SQL','nivel','avancado');
