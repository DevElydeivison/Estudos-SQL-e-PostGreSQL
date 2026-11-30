CREATE SCHEMA IF NOT EXISTS biblioteca;
CREATE TABLE IF NOT EXISTS biblioteca.usuarios(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,nome text NOT NULL,email text NOT NULL UNIQUE);
CREATE TABLE IF NOT EXISTS biblioteca.livros(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,isbn text NOT NULL UNIQUE,titulo text NOT NULL,exemplares integer NOT NULL CHECK(exemplares>=0));
CREATE TABLE IF NOT EXISTS biblioteca.emprestimos(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,usuario_id bigint NOT NULL REFERENCES biblioteca.usuarios(id),livro_id bigint NOT NULL REFERENCES biblioteca.livros(id),retirada date NOT NULL DEFAULT CURRENT_DATE,prevista date NOT NULL,devolucao date,CHECK(prevista>=retirada),CHECK(devolucao IS NULL OR devolucao>=retirada));
INSERT INTO biblioteca.usuarios(nome,email) VALUES('Leitora','leitora@exemplo.test') ON CONFLICT(email) DO NOTHING;
INSERT INTO biblioteca.livros(isbn,titulo,exemplares) VALUES('9780000000001','Fundamentos de Bancos de Dados',3) ON CONFLICT(isbn) DO NOTHING;
-- Relatório de empréstimos atrasados
SELECT u.nome,l.titulo,e.prevista,CURRENT_DATE-e.prevista AS dias_atraso FROM biblioteca.emprestimos e JOIN biblioteca.usuarios u ON u.id=e.usuario_id JOIN biblioteca.livros l ON l.id=e.livro_id WHERE e.devolucao IS NULL AND e.prevista<CURRENT_DATE;
