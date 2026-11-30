# ACID, isolamento e concorrência

## Objetivos

Compreender **acid, isolamento e concorrência**, identificar quando aplicar o recurso e executar consultas PostgreSQL em ambiente de estudo.

## Teoria

Atomicidade: tudo ou nada; consistência: restrições preservadas; isolamento: concorrência controlada; durabilidade: commit persiste. PostgreSQL usa MVCC. READ COMMITTED é padrão; REPEATABLE READ e SERIALIZABLE oferecem garantias mais fortes, com necessidade de retry em conflitos. SELECT FOR UPDATE bloqueia linhas para atualização coordenada.

### Modelo mental e boas práticas

1. Entenda a entrada (tabelas, colunas, tipos e cardinalidades).
2. Determine o resultado esperado e os casos de borda (NULL, duplicatas, concorrência).
3. Escreva a consulta mais clara antes de otimizar.
4. Verifique o resultado com dados conhecidos e, quando necessário, `EXPLAIN`.
5. Use parâmetros para valores fornecidos pelo usuário; nunca concatene SQL não confiável.

## Exemplo comentado

Abra `exemplo.sql` e execute após `setup/01-schema.sql` e `setup/02-seed.sql`. As linhas de comentários indicam o propósito de cada consulta.

## Exercício de aprofundamento

Simule duas sessões concorrentes; explique lost update, deadlock e retry.

## Checklist

- [ ] Consigo explicar o conceito sem consultar anotações.
- [ ] Executei e adaptei o exemplo.
- [ ] Considerei valores nulos, duplicatas e restrições.
- [ ] Registrei um caso em que o recurso não é indicado.

## Documentação oficial

https://www.postgresql.org/docs/current/
