---
title: "paymentAvailable()"
order: 139
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.39d432
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# paymentAvailable()

A plsql function of the source database: it reads 2 table(s) and writes none, returns `NUMBER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/352a-353a/oracle/277_BF2081237_C_Payment_Available.sql`
- language: plsql · fidelity: statements · statements recovered: 11
- arguments: `p_C_Payment_ID IN NUMBER`
- returns: `NUMBER`
- also defined in `migration-historic/i2.0z/oracle/201403261215_IDEMPIERE-1856.sql` (plsql)
- also defined in `db/oracle/functions/C_Payment_Available.sql` (plsql)
- also defined in `db/postgresql/functions/C_Payment_Available.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201403261215_IDEMPIERE-1856.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)

**Reads:** [C_PAYMENT](../../source/data-model/c/c_payment.md), `C_PAYMENT_V`

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 33 | `sql` |  | c_payment |
| 37 | `if` | `(v_Amt IS NOT NULL)` |  |
| 38 | · `return` |  |  |
| 42 | `sql` |  | c_payment_v |
| 49 | `loop` |  |  |
| 50 | · `assign` |  |  |
| 51 | · `assign` |  |  |
| 55 | `if` | `(v_AvailableAmt BETWEEN -0.00999 AND 0.00999)` |  |
| 56 | · `assign` |  |  |
| 59 | `assign` |  |  |
| 60 | `return` |  |  |

