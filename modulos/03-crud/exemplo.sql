-- CRUD e transações simples: execute em banco de estudo.
-- Consulta ou operação principal
INSERT INTO laboratorio_tipos(titulo,preco) VALUES ('Caderno',19.90) RETURNING id,titulo;

-- Variação para explorar o comportamento
UPDATE laboratorio_tipos SET preco = preco * 1.10 WHERE titulo = 'Caderno' RETURNING *;
