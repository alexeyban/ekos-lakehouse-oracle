---
title: "currencyConvert()"
order: 96
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.0fc488
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# currencyConvert()

A plpgsql function of the source database: it touches no table, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `db/postgresql/functions/C_Currency_Convert.sql`
- language: plpgsql · fidelity: statements · statements recovered: 8
- arguments: `p_Amount		NUMERIC, p_CurFrom_ID		NUMERIC, p_CurTo_ID		NUMERIC, p_ConvDate		timestamp with time zone, p_ConversionType_ID IN	NUMERIC, p_Client_ID		NUMERIC, p_Org_ID		NUMERIC`
- returns: `numeric`
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `db/oracle/functions/C_Currency_Convert.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)

## Statements

| line | statement | condition |
|---|---|---|
| 39 | `if` | `(p_Amount = 0 OR p_CurFrom_ID = p_CurTo_ID)` |
| 40 | · `return` |  |
| 43 | `if` | `(p_Amount IS NULL OR p_CurFrom_ID IS NULL OR p_CurTo_ID IS NULL)` |
| 44 | · `return` |  |
| 48 | `assign` |  |
| 49 | `if` | `(v_Rate IS NULL)` |
| 50 | · `return` |  |
| 54 | `return` |  |

