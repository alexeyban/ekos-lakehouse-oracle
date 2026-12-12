---
title: "add_missing_translations()"
order: 3
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.371dfd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# add_missing_translations()

A plpgsql function of the source database: it reads 2 table(s) and writes none, returns `void`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/processes_post_migration/postgresql/01_add_missing_translations.sql`
- language: plpgsql · fidelity: statements · statements recovered: 14
- returns: `void`

**Reads:** [AD_COLUMN](../../source/data-model/ad/ad_column.md), [AD_TABLE](../../source/data-model/ad/ad_table.md)

## Statements

| line | statement | reads |
|---|---|---|
| 12 | `loop` | ad_table |
| 19 | · `if` | ad_column, ad_table |
| 24 | · · `assign` |  |
| 26 | · · `assign` |  |
| 28 | · `assign` |  |
| 37 | · `assign` |  |
| 42 | · `sql` | ad_table |
| 47 | · `loop` | ad_column, ad_table |
| 55 | · · `assign` |  |
| 56 | · · `assign` |  |
| 59 | · `assign` |  |
| 60 | · `assign` |  |
| 71 | · `assign` |  |
| 73 | · `dynamic_execute` |  |

condition is given for 1 of 14 rows only: 19 (`EXISTS (<br>          SELECT 1<br>              FROM AD_Column cl<br>              JOIN AD_Table tb ON (cl.AD_Table_ID=tb.AD_Table_ID)<br>              WHERE tb.TableName=t.tablename AND cl.IsKey='Y' AND cl.ColumnName LIKE '%_ID')`).

