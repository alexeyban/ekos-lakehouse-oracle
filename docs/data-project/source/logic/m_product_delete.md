---
title: "M_Product_Delete()"
order: 132
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.780a47
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_Product_Delete()

A plsql function of the source database: it reads 1 table(s) and writes none. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/oracle/procedures/M_Product_Delete.sql`
- language: plsql · fidelity: statements · statements recovered: 7
- arguments: `whereClause IN VARCHAR2 DEFAULT NULL`

**Reads:** [M_PRODUCT](../../source/data-model/m/m_product.md)

## Statements

| line | statement | condition |
|---|---|---|
| 24 | `if` | `(whereClause IS NULL OR LENGTH(whereClause) = 0)` |
| 25 | · `loop` |  |
| 26 | · · `block` |  |
| 27 | · · · `perform` |  |
| 28 | · · · `sql` |  |
| 30 | · · · `perform` |  |
| 32 | · · · `perform` |  |

