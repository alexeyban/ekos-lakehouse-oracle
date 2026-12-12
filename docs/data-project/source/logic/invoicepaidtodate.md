---
title: "InvoicepaidToDate()"
order: 125
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.ba8ffc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# InvoicepaidToDate()

A plpgsql function of the source database: it reads 3 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i2.0z/postgresql/201403261215_IDEMPIERE-1856.sql`
- language: plpgsql · fidelity: statements · statements recovered: 10
- arguments: `p_C_Invoice_ID		IN	numeric, p_C_Currency_ID	    	IN	numeric, p_MultiplierAP		IN	numeric, -- DEFAULT 1<br>	p_DateAcct 		IN	timestamp with time zone`
- returns: `numeric`
- also defined in `migration-historic/352a-353a/postgresql/316_replace_pljava_for352.sql` (plpgsql)
- also defined in `db/postgresql/functions/C_Invoice_PaidToDate.sql` (plpgsql)
- also defined in `migration-historic/340s-351a/oracle/174_InvoicepaidToDate.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `db/oracle/functions/C_Invoice_PaidToDate.sql` (plsql)
- also defined in `migration-historic/i2.0z/oracle/201403261215_IDEMPIERE-1856.sql` (plsql)
- also defined in `migration-historic/353a-354a/postgresql/443_BF2714803_InvoicepaidToDate.sql` (plpgsql)

**Reads:** [C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md), [C_ALLOCATIONLINE](../../source/data-model/c/c_allocationline.md), [C_CURRENCY](../../source/data-model/c/c_currency.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 375 | `sql` |  | c_currency |
| 380 | `sql` |  |  |
| 383 | `if` | `(p_MultiplierAP IS NOT NULL)` |  |
| 384 | · `assign` |  |  |
| 387 | `loop` |  | c_allocationhdr, c_allocationline |
| 393 | · `assign` |  |  |
| 399 | `if` | `(v_PaymentAmt > -v_Min AND v_PaymentAmt < v_Min)` |  |
| 400 | · `assign` |  |  |
| 404 | `assign` |  |  |
| 406 | `return` |  |  |

