---
title: "currencyRound()"
order: 100
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.d07533
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# currencyRound()

A plpgsql function of the source database: it reads 1 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/354a-360lts/postgresql/582_BF2528459_CurrencyRound_PostgreSQL.sql`
- language: plpgsql · fidelity: statements · statements recovered: 8
- arguments: `p_Amount	NUMERIC, p_CurTo_ID	NUMERIC, p_Costing	character varying		--	Default 'N'`
- returns: `numeric`
- also defined in `migration-historic/352a-353a/postgresql/316_replace_pljava_for352.sql` (plpgsql)
- also defined in `db/postgresql/functions/C_Currency_Round.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `migration-historic/353a-354a/postgresql/398_currencyround.sql` (plpgsql)
- also defined in `db/oracle/functions/C_Currency_Round.SQL` (plsql)

**Reads:** [C_CURRENCY](../../source/data-model/c/c_currency.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 37 | `if` | `(p_Amount IS NULL OR p_CurTo_ID IS NULL)` |  |
| 38 | · `return` |  |  |
| 42 | `sql` |  | c_currency |
| 47 | `if` | `(v_StdPrecision IS NULL)` |  |
| 48 | · `return` |  |  |
| 51 | `if` | `(p_Costing = 'Y')` |  |
| 52 | · `return` |  |  |
| 55 | `return` |  |  |

