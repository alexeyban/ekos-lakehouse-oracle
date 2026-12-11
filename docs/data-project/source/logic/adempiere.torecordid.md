---
title: "adempiere.torecordid()"
order: 60
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.bb7508
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.torecordid()

- defined in: `postgres://idempiere-db/adempiere/function/torecordid(p_tablename character varying, p_uu_value character varying)`
- language: plpgsql · fidelity: statements · statements recovered: 10 · unrecovered: 0
- arguments: `p_tablename character varying, p_uu_value character varying`
- returns: `integer`

**Reads:** [AD_COLUMN](../../source/data-model/ad/ad_column.md), [AD_TABLE](../../source/data-model/ad/ad_table.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 10 | `sql` |  | ad_column, ad_table |  |
| 16 | `if` | `(id_column IS NULL)` |  |  |
| 17 | · `raise` |  |  |  |
| 20 | `if` | `(length(p_tablename) <= 27)` |  |  |
| 21 | · `assign` |  |  |  |
| 23 | · `sql` |  | ad_column, ad_table |  |
| 31 | `if` | `(uu_column IS NULL)` |  |  |
| 32 | · `raise` |  |  |  |
| 35 | `dynamic_execute` |  |  |  |
| 39 | `return` |  |  |  |

