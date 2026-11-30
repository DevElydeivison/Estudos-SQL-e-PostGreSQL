INSERT INTO loja.clientes(id,nome,email,cidade) VALUES (1,'Ana','ana@exemplo.test','Recife'),(2,'Bruno','bruno@exemplo.test','Olinda'),(3,'Carla','carla@exemplo.test','Recife'),(4,'Diego','diego@exemplo.test','Jaboatão') ON CONFLICT (id) DO NOTHING;
INSERT INTO loja.categorias(id,nome) VALUES (1,'Informática'),(2,'Livros'),(3,'Acessórios') ON CONFLICT(id) DO NOTHING;
INSERT INTO loja.produtos(id,categoria_id,nome,preco,estoque) VALUES (1,1,'Teclado',150,10),(2,1,'Monitor',900,4),(3,2,'SQL Essencial',80,20),(4,3,'Mouse',60,30),(5,2,'PostgreSQL Prático',120,8) ON CONFLICT(id) DO NOTHING;
INSERT INTO loja.pedidos(id,cliente_id,criado_em,status,total) VALUES (1,1,'2026-01-10 10:00+00','pago',210),(2,2,'2026-02-12 10:00+00','pago',900),(3,1,'2026-03-03 10:00+00','pendente',120),(4,3,'2026-03-08 10:00+00','cancelado',80),(5,3,'2026-04-08 10:00+00','pago',230) ON CONFLICT(id) DO NOTHING;
INSERT INTO loja.itens_pedido(pedido_id,produto_id,quantidade,preco_unitario) VALUES (1,1,1,150),(1,4,1,60),(2,2,1,900),(3,5,1,120),(4,3,1,80),(5,1,1,150),(5,3,1,80) ON CONFLICT DO NOTHING;
SELECT setval(pg_get_serial_sequence('loja.clientes','id'),(SELECT max(id) FROM loja.clientes));
SELECT setval(pg_get_serial_sequence('loja.categorias','id'),(SELECT max(id) FROM loja.categorias));
SELECT setval(pg_get_serial_sequence('loja.produtos','id'),(SELECT max(id) FROM loja.produtos));
SELECT setval(pg_get_serial_sequence('loja.pedidos','id'),(SELECT max(id) FROM loja.pedidos));
