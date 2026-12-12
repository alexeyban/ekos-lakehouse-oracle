---
title: "currencyBase()"
order: 95
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.58266d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# currencyBase()

A plpgsql function of the source database: it reads 2 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql`
- language: plpgsql · fidelity: statements · statements recovered: 6
- arguments: `p_Amount	NUMERIC, p_CurFrom_ID	NUMERIC, p_ConvDate	timestamp with time zone, p_Client_ID	NUMERIC, p_Org_ID	NUMERIC`
- returns: `numeric`
- also defined in `db/postgresql/functions/C_Currency_Base.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `db/oracle/functions/C_Currency_Base.sql` (plsql)

**Reads:** [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md), [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 113 | `sql` |  | ad_clientinfo, c_acctschema |
| 119 | `if` | `(v_CurTo_ID IS NULL)` |  |
| 120 | · `return` |  |  |
| 123 | `if` | `(p_CurFrom_ID = v_CurTo_ID)` |  |
| 124 | · `return` |  |  |
| 127 | `return` |  |  |

