# Modelagem e normalização

## Objetivos

Compreender **modelagem e normalização**, identificar quando aplicar o recurso e executar consultas PostgreSQL em ambiente de estudo.

## Teoria

Identifique entidades, atributos e cardinalidades. 1FN elimina grupos repetidos; 2FN trata dependências parciais de chaves compostas; 3FN evita dependências transitivas. Normalizar reduz anomalias; desnormalizar pode ser útil quando medido. PK identifica; FK referencia; UNIQUE garante unicidade.

### Modelo mental e boas práticas

1. Entenda a entrada (tabelas, colunas, tipos e cardinalidades).
2. Determine o resultado esperado e os casos de borda (NULL, duplicatas, concorrência).
3. Escreva a consulta mais clara antes de otimizar.
4. Verifique o resultado com dados conhecidos e, quando necessário, `EXPLAIN`.
5. Use parâmetros para valores fornecidos pelo usuário; nunca concatene SQL não confiável.

## Exemplo comentado

Abra `exemplo.sql` e execute após `setup/01-schema.sql` e `setup/02-seed.sql`. As linhas de comentários indicam o propósito de cada consulta.

## Exercício de aprofundamento

Desenhe cardinalidade entre clientes, pedidos e itens; explique anomalia de atualização.

## Checklist

- [ ] Consigo explicar o conceito sem consultar anotações.
- [ ] Executei e adaptei o exemplo.
- [ ] Considerei valores nulos, duplicatas e restrições.
- [ ] Registrei um caso em que o recurso não é indicado.

## Documentação oficial

https://www.postgresql.org/docs/current/
