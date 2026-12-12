---
title: "nextidfunc()"
order: 136
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.f96d71
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# nextidfunc()

A plpgsql function of the source database: it touches no table, returns `INTEGER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/postgresql/functions/nextIDFunc.sql`
- language: plpgsql · fidelity: statements · statements recovered: 2
- arguments: `p_AD_Sequence_ID 	IN 	INTEGER, p_System 		IN 	VARCHAR`
- returns: `INTEGER`
- also defined in `migration-historic/340s-351a/oracle/167_create_nextidfunc.sql` (plsql)
- also defined in `db/oracle/functions/nextIDFunc.sql` (plsql)
- also defined in `migration-historic/352a-353a/postgresql/316_replace_pljava_for352.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 10 | `assign` |  |  |  |
| 11 | `return` |  |  |  |

