---
title: "register_migration_script()"
order: 146
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.fbfc6b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# register_migration_script()

A plpgsql function of the source database: it reads 2 table(s) and writes 2, returns `character varying`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/360lts-i1.0a/postgresql/901_IDEMPIERE-420.sql`
- language: plpgsql · fidelity: statements · statements recovered: 9
- arguments: `IN p_script character varying`
- returns: `character varying`
- also defined in `db/postgresql/functions/register_migration_script.sql` (plpgsql)
- also defined in `db/oracle/functions/register_migration_script.sql` (plsql)
- also defined in `migration-historic/360lts-i1.0a/oracle/901_IDEMPIERE-420.sql` (plsql)

**Reads:** [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md), [AD_SYSTEM](../../source/data-model/ad/ad_system.md)

**Writes:** [AD_MIGRATIONSCRIPT](../../source/data-model/ad/ad_migrationscript.md), [AD_SYSTEM](../../source/data-model/ad/ad_system.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 7 | `assign` |  |  |  |
| 8 | `sql` |  |  | ad_system |
| 12 | `sql` |  | ad_migrationscript |  |
| 16 | `if` | `(v_scriptid IS NULL)` |  |  |
| 18 | · `sql` |  | ad_system | ad_migrationscript |
| 33 | · `assign` |  |  |  |
| 34 | · `raise` |  |  |  |
| 35 | · `sql` |  |  | ad_migrationscript |
| 39 | `return` |  |  |  |

