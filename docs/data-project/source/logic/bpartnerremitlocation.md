---
title: "bpartnerRemitLocation()"
order: 92
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.dc476b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# bpartnerRemitLocation()

- defined in: `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql`
- language: plpgsql · fidelity: statements · statements recovered: 4 · unrecovered: 0
- arguments: `p_C_BPartner_ID C_BPartner.C_BPartner_ID%TYPE`
- returns: `numeric`
- also defined in `migration-historic/i2.0/oracle/201312110939_IDEMPIERE-1625.sql` (plsql)
- also defined in `migration-historic/i2.0/postgresql/201312110939_IDEMPIERE-1625.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `db/postgresql/functions/C_BPartner_RemitLocation.sql` (plpgsql)
- also defined in `db/oracle/functions/C_BPartner_RemitLocation.SQL` (plsql)

**Reads:** [C_BPARTNER_LOCATION](../../source/data-model/c/c_bpartner_location.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 563 | `loop` |  | c_bpartner_location |  |
| 569 | · `if` | `(v_C_Location_ID IS NULL)` |  |  |
| 570 | · · `assign` |  |  |  |
| 573 | `return` |  |  |  |

