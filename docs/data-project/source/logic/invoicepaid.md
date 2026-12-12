---
title: "invoicePaid()"
order: 124
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.eb80d9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# invoicePaid()

A plpgsql function of the source database: it reads 3 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql`
- language: plpgsql · fidelity: statements · statements recovered: 10
- arguments: `p_C_Invoice_ID		NUMERIC, p_C_Currency_ID	    	NUMERIC, p_MultiplierAP		NUMERIC	-- DEFAULT 1`
- returns: `numeric`
- also defined in `db/oracle/functions/C_Invoice_Paid.sql` (plsql)
- also defined in `migration-historic/i2.0z/oracle/201403261215_IDEMPIERE-1856.sql` (plsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `db/postgresql/functions/C_Invoice_Paid.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201403261215_IDEMPIERE-1856.sql` (plpgsql)

**Reads:** [C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md), [C_ALLOCATIONLINE](../../source/data-model/c/c_allocationline.md), [C_CURRENCY](../../source/data-model/c/c_currency.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 914 | `sql` |  | c_currency |
| 919 | `sql` |  |  |
| 922 | `if` | `(p_MultiplierAP IS NOT NULL)` |  |
| 923 | · `assign` |  |  |
| 926 | `loop` |  | c_allocationhdr, c_allocationline |
| 935 | · `assign` |  |  |
| 941 | `if` | `(v_PaymentAmt > -v_Min AND v_PaymentAmt < v_Min)` |  |
| 942 | · `assign` |  |  |
| 946 | `assign` |  |  |
| 948 | `return` |  |  |

