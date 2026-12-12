---
title: "adempiere.currencyconvert()"
order: 21
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.fcedf9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.currencyconvert()

A plpgsql function of the source database: it touches no table, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/currencyconvert(p_amount numeric, p_curfrom_id numeric, p_curto_id numeric, p_convdate timestamp with time zone, p_conversiontype_id numeric, p_client_id numeric, p_org_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 8
- arguments: `p_amount numeric, p_curfrom_id numeric, p_curto_id numeric, p_convdate timestamp with time zone, p_conversiontype_id numeric, p_client_id numeric, p_org_id numeric`
- returns: `numeric`

## Statements

| line | statement | condition |
|---|---|---|
| 33 | `if` | `(p_Amount = 0 OR p_CurFrom_ID = p_CurTo_ID)` |
| 34 | · `return` |  |
| 37 | `if` | `(p_Amount IS NULL OR p_CurFrom_ID IS NULL OR p_CurTo_ID IS NULL)` |
| 38 | · `return` |  |
| 42 | `assign` |  |
| 43 | `if` | `(v_Rate IS NULL)` |
| 44 | · `return` |  |
| 48 | `return` |  |

