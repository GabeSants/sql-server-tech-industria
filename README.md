# TechIndustria — Banco de Dados Relacional (SQL Server)

Banco de dados relacional desenvolvido em **Microsoft SQL Server (T-SQL)** a partir de planilhas com dados não normalizados, provenientes de um cenário corporativo fictício (**TechIndustria**).

> **Status:** Em andamento — o projeto está sendo desenvolvido durante o curso de **Programação de Banco de Dados** do **SENAI**.

O objetivo é simular o processo de desenvolvimento de um banco de dados relacional desde sua origem: análise e normalização dos dados, modelagem da estrutura, implementação das restrições de integridade e execução de consultas SQL. Conforme o curso avança, novos scripts e recursos serão adicionados.

## Processo de Desenvolvimento

1. **Normalização de Dados:** análise das planilhas de origem e aplicação de técnicas de normalização para reduzir redundâncias e evitar anomalias, resultando na decomposição em **15 tabelas**, contemplando entidades principais, estruturas compartilhadas (`Enderecos` e `Contatos`) e tabelas associativas para relacionamentos muitos-para-muitos (N:N).

2. **Modelagem Lógica (DBML/DER):** especificação do esquema relacional utilizando **DBML** e geração do Diagrama Entidade-Relacionamento no **dbdiagram.io**, definindo chaves primárias (`PK`), chaves estrangeiras (`FK`), tipos de dados e cardinalidades.

3. **Implementação Estrutural (DDL):** criação do banco de dados `TechIndustria`, das tabelas e suas estruturas, padronização de nomenclatura e aplicação de constraints de integridade referencial (`FOREIGN KEY`) utilizando T-SQL.

4. **Carga e Validação (DML):** realização de testes de integridade referencial, incluindo uma tentativa proposital de violação de chave estrangeira (**Mensagem 547**), carga inicial dos registros e operações CRUD (`INSERT`, `SELECT`, `UPDATE` e `DELETE`) nas tabelas `Fornecedores` e `Clientes`.

5. **Consultas SQL (DQL):** recuperação, filtragem e organização de registros utilizando `ORDER BY`, `DISTINCT`, `TOP`, paginação (`OFFSET / FETCH`), operadores e predicados de filtragem (`IS NULL`, `IN`, `LIKE`, `BETWEEN`) e relacionamentos entre tabelas com `JOIN`.

## Diagrama Entidade-Relacionamento (DER)

![Diagrama DER - TechIndustria](00_modelagem/diagrama_der.png)

## Estrutura do Repositório

```text
sql-server-tech-industria/
├── 00_modelagem/
│   ├── modelo_tech_industria.dbml
│   └── diagrama_der.png
├── 01_ddl_estrutura/
│   ├── 01_criacao_banco_e_tabelas.sql
│   ├── 02_correcao_nomenclatura.sql
│   └── 03_chaves_estrangeiras.sql
├── 02_dml_carga_e_testes/
│   ├── 04_teste_integridade_referencial.sql
│   ├── 05_carga_inicial_dados.sql
│   ├── 06_crud_fornecedores.sql
│   └── 07_crud_clientes.sql
├── 03_consultas_dql/
│   ├── 08_ordenacao_distinct_paginacao.sql
│   ├── 09_filtros_where.sql
│   └── 10_exercicios_joins.sql
├── .gitignore
└── README.md
```