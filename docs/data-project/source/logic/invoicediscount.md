---
title: "invoiceDiscount()"
order: 121
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.a9362d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# invoiceDiscount()

A plpgsql function of the source database: it reads 3 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql`
- language: plpgsql · fidelity: statements · statements recovered: 14
- arguments: `p_C_Invoice_ID		       	NUMERIC, p_paydate 			timestamp with time zone, p_C_InvoicePaySchedule_ID	NUMERIC`
- returns: `numeric`
- also defined in `migration/iD12/oracle/202506181505_IDEMPIERE-6588.sql` (plsql)
- also defined in `migration-historic/i2.0z/oracle/201408111139_IDEMPIERE-2134.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201408111139_IDEMPIERE-2134.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/oracle/201405301104_IDEMPIERE-1856.sql` (plsql)
- also defined in `migration/iD12/postgresql/202506181505_IDEMPIERE-6588.sql` (plpgsql)
- also defined in `db/oracle/functions/C_Invoice_Discount.sql` (plsql)
- also defined in `db/postgresql/functions/C_Invoice_Discount.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301104_IDEMPIERE-1856.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)

**Reads:** [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md), [C_INVOICE](../../source/data-model/c/c_invoice.md), [C_INVOICEPAYSCHEDULE](../../source/data-model/c/c_invoicepayschedule.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 456 | `block` |  |  |
| 468 | · `sql` |  | ad_clientinfo, c_invoice |
| 477 | · `if` | `(v_IsDiscountLineAmt = 'Y')` |  |
| 478 | · · `assign` |  |  |
| 480 | · · `assign` |  |  |
| 484 | · `if` | `(v_Amount = 0)` |  |
| 485 | · · `return` |  |  |
| 487 | · `if` | `(p_PayDate IS NOT NULL)` |  |
| 488 | · · `assign` |  |  |
| 492 | · `if` | `(v_IsPayScheduleValid='Y' AND p_C_InvoicePaySchedule_ID > 0)` |  |
| 493 | · · `sql` |  | c_invoicepayschedule |
| 499 | · · `return` |  |  |
| 503 | · `return` |  |  |
| 508 | · `return` |  |  |

