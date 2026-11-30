# Guia de estudos e revisão

## Método

1. Faça uma previsão do resultado da consulta antes de executá-la.
2. Execute e compare; se divergir, explique o motivo.
3. Reescreva sem copiar, preferindo legibilidade.
4. Teste com `NULL`, dados repetidos, datas-limite e tabelas vazias.
5. Em performance, crie volume realista e meça com `EXPLAIN (ANALYZE, BUFFERS)`.

## Perguntas para entrevistas

- Qual diferença entre WHERE e HAVING?
- Como LEFT JOIN pode virar INNER JOIN ao filtrar a tabela da direita?
- Por que COUNT(*) difere de COUNT(coluna)?
- O que é MVCC e qual o isolamento padrão do PostgreSQL?
- Como diagnosticar consulta lenta? Quando índice não ajuda?
- O que é N+1? Como resolver sem multiplicar totais?
- Como parametrizar SQL contra injeção?
- Por que transações SERIALIZABLE podem exigir retry?

## Erros frequentes

- Esquecer WHERE em UPDATE/DELETE.
- Usar `= NULL` em vez de `IS NULL`.
- Somar totais após JOIN 1:N sem considerar duplicação.
- Confiar na ordem sem ORDER BY.
- Usar FLOAT para valores monetários exatos.
- Medir desempenho só com cinco linhas.
