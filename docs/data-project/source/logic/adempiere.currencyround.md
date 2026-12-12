---
title: "adempiere.currencyround()"
order: 25
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.88142e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.currencyround()

A plpgsql function of the source database: it reads 1 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/currencyround(p_amount numeric, p_curto_id numeric, p_costing character varying)`
- language: plpgsql · fidelity: statements · statements recovered: 8
- arguments: `p_amount numeric, p_curto_id numeric, p_costing character varying`
- returns: `numeric`

**Reads:** [C_CURRENCY](../../source/data-model/c/c_currency.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 33 | `if` | `(p_Amount IS NULL OR p_CurTo_ID IS NULL)` |  |
| 34 | · `return` |  |  |
| 38 | `sql` |  | c_currency |
| 43 | `if` | `(v_StdPrecision IS NULL)` |  |
| 44 | · `return` |  |  |
| 47 | `if` | `(p_Costing = 'Y')` |  |
| 48 | · `return` |  |  |
| 51 | `return` |  |  |

