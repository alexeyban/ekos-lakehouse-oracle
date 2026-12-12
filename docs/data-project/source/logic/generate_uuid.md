---
title: "Generate_UUID()"
order: 116
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.827fd4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# Generate_UUID()

A plpgsql function of the source database: it touches no table, returns `uuid`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/iD13/postgresql/202510101903_IDEMPIERE-6650-generate_uuid.sql`
- language: plpgsql · fidelity: statements · statements recovered: 7
- arguments: `ts timestamp with time zone DEFAULT clock_timestamp()`
- returns: `uuid`
- also defined in `migration/iD13/postgresql/202603251035_IDEMPIERE-6650-generate_uuid.sql` (plpgsql)
- also defined in `migration-historic/360lts-i1.0a/postgresql/840_IDEMPIERE-274.sql` (plpgsql)
- also defined in `db/postgresql/functions/Generate_UUID.sql` (plpgsql)
- also defined in `db/oracle/functions/Generate_UUID.sql` (plsql)
- also defined in `migration-historic/360lts-i1.0a/oracle/840_IDEMPIERE-274.sql` (plsql)
- also defined in `migration-historic/360lts-i1.0a/postgresql/874_IDEMPIERE-384.sql` (plpgsql)

## Statements

| line | statement |
|---|---|
| 17 | `assign` |
| 19 | `assign` |
| 21 | `assign` |
| 23 | `assign` |
| 28 | `assign` |
| 30 | `assign` |
| 31 | `return` |

