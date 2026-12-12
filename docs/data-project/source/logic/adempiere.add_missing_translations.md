---
title: "adempiere.add_missing_translations()"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.943c9e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.add_missing_translations()

A plpgsql function of the source database: it reads 2 table(s) and writes none, returns `void`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/add_missing_translations()`
- language: plpgsql · fidelity: statements · statements recovered: 14
- returns: `void`

**Reads:** [AD_COLUMN](../../source/data-model/ad/ad_column.md), [AD_TABLE](../../source/data-model/ad/ad_table.md)

## Statements

| line | statement | reads |
|---|---|---|
| 15 | `loop` | ad_table |
| 22 | · `if` | ad_column, ad_table |
| 27 | · · `assign` |  |
| 29 | · · `assign` |  |
| 31 | · `assign` |  |
| 40 | · `assign` |  |
| 45 | · `sql` | ad_table |
| 50 | · `loop` | ad_column, ad_table |
| 58 | · · `assign` |  |
| 59 | · · `assign` |  |
| 62 | · `assign` |  |
| 63 | · `assign` |  |
| 74 | · `assign` |  |
| 76 | · `dynamic_execute` |  |

condition is given for 1 of 14 rows only: 22 (`EXISTS (<br>          SELECT 1<br>              FROM AD_Column cl<br>              JOIN AD_Table tb ON (cl.AD_Table_ID=tb.AD_Table_ID)<br>              WHERE tb.TableName=t.tablename AND cl.IsKey='Y' AND cl.ColumnName LIKE '%_ID')`).

