---
title: "adempiere.currencyround()"
order: 25
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 1.713515
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# adempiere.currencyround()

- defined in: `postgres://idempiere-db/adempiere/function/currencyround(p_amount numeric, p_curto_id numeric, p_costing character varying)`
- language: plpgsql · fidelity: statements · statements recovered: 8 · unrecovered: 0
- arguments: `p_amount numeric, p_curto_id numeric, p_costing character varying`
- returns: `numeric`

**Reads:** [C_CURRENCY](../../source/data-model/c/c_currency.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 33 | `if` | `(p_Amount IS NULL OR p_CurTo_ID IS NULL)` |  |  |
| 34 | · `return` |  |  |  |
| 38 | `sql` |  | c_currency |  |
| 43 | `if` | `(v_StdPrecision IS NULL)` |  |  |
| 44 | · `return` |  |  |  |
| 47 | `if` | `(p_Costing = 'Y')` |  |  |
| 48 | · `return` |  |  |  |
| 51 | `return` |  |  |  |

