---
title: "torecordid()"
order: 150
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.fc1b6f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# torecordid()

A plpgsql function of the source database: it reads 2 table(s) and writes none, returns `INTEGER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/postgresql/functions/torecordid.sql`
- language: plpgsql · fidelity: statements · statements recovered: 10
- arguments: `p_tablename  IN 	VARCHAR, p_uu_value IN 	VARCHAR`
- returns: `INTEGER`
- also defined in `db/oracle/functions/torecordid.sql` (plsql)
- also defined in `migration/iD10/oracle/202302220654_IDEMPIERE-5586.sql` (plsql)
- also defined in `migration/iD13/postgresql/202510101903_IDEMPIERE-6650-generate_uuid.sql` (plpgsql)
- also defined in `migration/iD13/oracle/202512311030_IDEMPIERE-6803.sql` (plsql)
- also defined in `migration/iD10/postgresql/202302220654_IDEMPIERE-5586.sql` (plpgsql)

**Reads:** [AD_COLUMN](../../source/data-model/ad/ad_column.md), [AD_TABLE](../../source/data-model/ad/ad_table.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 11 | `sql` |  | ad_column, ad_table |
| 17 | `if` | `(id_column IS NULL)` |  |
| 18 | · `raise` |  |  |
| 21 | `if` | `(length(p_tablename) <= 27)` |  |
| 22 | · `assign` |  |  |
| 24 | · `sql` |  | ad_column, ad_table |
| 32 | `if` | `(uu_column IS NULL)` |  |
| 33 | · `raise` |  |  |
| 36 | `dynamic_execute` |  |  |
| 40 | `return` |  |  |

