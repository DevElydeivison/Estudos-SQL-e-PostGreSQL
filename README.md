# SQL & PostgreSQL — do básico ao avançado

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16%2B-336791?logo=postgresql&logoColor=white) ![SQL](https://img.shields.io/badge/SQL-Estudos-blue) ![License](https://img.shields.io/badge/license-MIT-green)

Repositório educacional em **português**, com teoria progressiva, consultas executáveis, exercícios com respostas separadas e projetos que simulam problemas reais. Autoria e organização: **Elydeivison Cesar**.

## Comece aqui

Requisitos: PostgreSQL 16+ e `psql` (ou Docker). Crie um banco de testes (NUNCA use banco de produção):

```bash
createdb estudos_sql
psql -d estudos_sql -v ON_ERROR_STOP=1 -f setup/01-schema.sql
psql -d estudos_sql -v ON_ERROR_STOP=1 -f setup/02-seed.sql
psql -d estudos_sql -f modulos/07-joins/exemplo.sql
```

Com Docker (PostgreSQL 16):
```bash
docker compose up -d
docker compose exec db psql -U estudos -d estudos_sql -f /workspace/setup/01-schema.sql
docker compose exec db psql -U estudos -d estudos_sql -f /workspace/setup/02-seed.sql
```

> **Segurança:** o `docker-compose.yml` usa credenciais locais de demonstração. Não exponha a porta nem reutilize as senhas em produção. Alguns exemplos de DDL e DML alteram dados: execute apenas em banco descartável. `EXPLAIN ANALYZE` realmente executa consultas.

## Organização

- `modulos/`: 18 módulos, cada um com teoria, termos, exemplos e desafio de aprofundamento.
- `exercicios/iniciante`, `intermediario`, `avancado`: **45 enunciados** (15 por nível).
- `solucoes/`: respostas comentadas em SQL, mantidas separadas dos desafios.
- `projetos/`: três projetos independentes (loja, biblioteca, analytics).
- `setup/`: esquema e massa de dados reutilizáveis.
- `GLOSSARIO.md`, `ROADMAP.md`, `CONTRIBUTING.md` e `docs/`.

## Projetos

| Projeto | Nível | Entregas |
|---|---|---|
| Loja e pedidos | Iniciante | Modelagem, constraints, CRUD, relatórios |
| Biblioteca e empréstimos | Intermediário | Relacionamentos, transações, regras e relatórios |
| Analytics de vendas | Avançado | CTEs, janelas, índices e análise de plano |

## Trilha sugerida

Estude a teoria, execute `exemplo.sql`, tente o desafio sem consultar a solução, compare abordagens e documente os aprendizados. Veja `ROADMAP.md` para plano de 18 semanas.

## Referências oficiais

- [Documentação PostgreSQL](https://www.postgresql.org/docs/current/)
- [Tutorial SQL](https://www.postgresql.org/docs/current/tutorial-sql.html)
- [EXPLAIN](https://www.postgresql.org/docs/current/using-explain.html)
- [Tipos de dados](https://www.postgresql.org/docs/current/datatype.html)

## Contato

[GitHub](https://github.com/DevElydeivison) · [LinkedIn](https://www.linkedin.com/in/elydeivisoncesar/) · [Portfólio](https://portfolioelydeivison.vercel.app/)

Licença MIT. Conteúdo educacional: valide decisões de segurança e desempenho no seu contexto.
