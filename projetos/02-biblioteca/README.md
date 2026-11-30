# Projeto 2 — Biblioteca e empréstimos

**Objetivo:** administrar livros, usuários e empréstimos. O script cria schema independente `biblioteca`.

## Requisitos

- ISBN único, disponibilidade controlada, empréstimos com data de devolução opcional.
- Restringir datas inválidas e gerar relatório de atrasos.
- Simular checkout em transação com `SELECT ... FOR UPDATE`.

## Execução

`psql -d estudos_sql -f projetos/02-biblioteca/schema.sql`

## Evolução

Crie trigger ou serviço transacional que impeça empréstimo de exemplar indisponível; simule concorrência em duas sessões e documente política de retry.
