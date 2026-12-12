---
title: "bomQtyAvailableASI()"
order: 84
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.68d8ae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# bomQtyAvailableASI()

A plpgsql function of the source database: it touches no table, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/352a-353a/postgresql/370_ASIFunctions.sql`
- language: plpgsql · fidelity: statements · statements recovered: 1
- arguments: `Product_ID numeric, AttributeSetInstance_ID numeric, Warehouse_ID numeric, Locator_ID numeric`
- returns: `numeric`
- also defined in `migration-historic/340s-351a/oracle/175_BomqtyavailableASI.sql` (plsql)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 918 | `return` |  |  |  |

