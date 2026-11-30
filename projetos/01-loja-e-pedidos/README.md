# Projeto 1 — Loja e pedidos

**Objetivo:** modelar catálogo, clientes, pedidos e itens com integridade referencial. 

## Requisitos

- Clientes com e-mail único, produtos com preço e estoque não negativos.
- Pedidos com status controlado e itens com quantidade positiva.
- Relatórios de faturamento, produtos vendidos e clientes sem pedidos.

## Execução

Execute `setup/01-schema.sql`, `setup/02-seed.sql` e depois `relatorios.sql`.

## Critérios de aceite

A receita dos pedidos pagos da massa inicial é **R$ 1.340,00**. Há **4 clientes**, **5 produtos** e **5 pedidos**. Explique por que somar pedidos após JOIN com itens pode duplicar totais.

## Evolução

Adicione histórico de alterações, testes de constraints, idempotência e uma transação de checkout.
