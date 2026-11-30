# Otimização e observabilidade

## Objetivos

Compreender **otimização e observabilidade**, identificar quando aplicar o recurso e executar consultas PostgreSQL em ambiente de estudo.

## Teoria

Comece medindo latência, cardinalidade e planos. ANALYZE atualiza estatísticas; VACUUM auxilia manutenção MVCC. N+1 ocorre quando a aplicação emite consultas repetidas. Pg_stat_statements ajuda a identificar consultas custosas se habilitado. Otimize com dados realistas, não apenas com índice por intuição.

### Modelo mental e boas práticas

1. Entenda a entrada (tabelas, colunas, tipos e cardinalidades).
2. Determine o resultado esperado e os casos de borda (NULL, duplicatas, concorrência).
3. Escreva a consulta mais clara antes de otimizar.
4. Verifique o resultado com dados conhecidos e, quando necessário, `EXPLAIN`.
5. Use parâmetros para valores fornecidos pelo usuário; nunca concatene SQL não confiável.

## Exemplo comentado

Abra `exemplo.sql` e execute após `setup/01-schema.sql` e `setup/02-seed.sql`. As linhas de comentários indicam o propósito de cada consulta.

## Exercício de aprofundamento

Investigue consulta lenta usando EXPLAIN, estatísticas, índices e benchmark.

## Checklist

- [ ] Consigo explicar o conceito sem consultar anotações.
- [ ] Executei e adaptei o exemplo.
- [ ] Considerei valores nulos, duplicatas e restrições.
- [ ] Registrei um caso em que o recurso não é indicado.

## Documentação oficial

https://www.postgresql.org/docs/current/
