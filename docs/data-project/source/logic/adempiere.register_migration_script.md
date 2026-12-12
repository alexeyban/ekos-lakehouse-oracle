---
title: "adempiere.register_migration_script()"
order: 56
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.50d6fe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.register_migration_script()

A plpgsql function of the source database: it reads 2 table(s) and writes 2, returns `character varying`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/register_migration_script(p_script character varying)`
- language: plpgsql · fidelity: statements · statements recovered: 9
- arguments: `p_script character varying`
- returns: `character varying`

**Reads:** [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md), [AD_SYSTEM](../../source/data-model/ad/ad_system.md)

**Writes:** [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md), [AD_SYSTEM](../../source/data-model/ad/ad_system.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 9 | `assign` |  |  |  |
| 10 | `sql` |  |  | ad_system |
| 14 | `sql` |  | ad_migrationscript |  |
| 18 | `if` | `(v_scriptid IS NULL)` |  |  |
| 20 | · `sql` |  | ad_system | ad_migrationscript |
| 35 | · `assign` |  |  |  |
| 36 | · `raise` |  |  |  |
| 37 | · `sql` |  |  | ad_migrationscript |
| 41 | `return` |  |  |  |

