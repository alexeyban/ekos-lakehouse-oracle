---
title: "InvoiceopenToDate()"
order: 123
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.468702
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# InvoiceopenToDate()

A plpgsql function of the source database: it reads 5 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql`
- language: plpgsql · fidelity: statements · statements recovered: 23
- arguments: `p_C_Invoice_ID             IN numeric, p_C_InvoicePaySchedule_ID   IN  numeric, p_DateAcct IN timestamp with time zone`
- returns: `numeric`
- also defined in `migration-historic/352a-353a/postgresql/316_replace_pljava_for352.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201403261215_IDEMPIERE-1856.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `migration-historic/353a-354a/postgresql/444_BF2714831_InvoiceopenToDate.sql` (plpgsql)
- also defined in `db/postgresql/functions/C_Invoice_OpenToDate.sql` (plpgsql)
- also defined in `migration-historic/340s-351a/oracle/173_InvoiceOpenToDate.sql` (plsql)
- also defined in `db/oracle/functions/C_Invoice_OpenToDate.sql` (plsql)
- also defined in `db/postgresql/functions/C_Invoice_OpenToDate.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201403261215_IDEMPIERE-1856.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/oracle/201403261215_IDEMPIERE-1856.sql` (plsql)

**Reads:** [C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md), [C_ALLOCATIONLINE](../../source/data-model/c/c_allocationline.md), [C_CURRENCY](../../source/data-model/c/c_currency.md), [C_INVOICEPAYSCHEDULE](../../source/data-model/c/c_invoicepayschedule.md), `C_INVOICE_V`

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 692 | `block` |  |  |
| 693 | · `sql` |  | c_invoice_v |
| 701 | · `return` |  |  |
| 705 | `sql` |  | c_currency |
| 710 | `sql` |  |  |
| 713 | `loop` |  | c_allocationhdr, c_allocationline |
| 723 | · `assign` |  |  |
| 724 | · `assign` |  |  |
| 732 | `if` | `(p_C_InvoicePaySchedule_ID > 0)` |  |
| 733 | · `assign` |  |  |
| 734 | · `loop` |  | c_invoicepayschedule |
| 738 | · · `if` | `(invoiceschedule.C_InvoicePaySchedule_ID = p_C_InvoicePaySchedule_ID)` |  |
| 739 | · · · `assign` |  |  |
| 740 | · · · `if` | `(invoiceschedule.DueAmt - v_Remaining < 0)` |  |
| 741 | · · · · `assign` |  |  |
| 745 | · · · `assign` |  |  |
| 746 | · · · `if` | `(v_Remaining < 0)` |  |
| 747 | · · · · `assign` |  |  |
| 753 | · `assign` |  |  |
| 758 | `if` | `(v_TotalOpenAmt > -v_Min AND v_TotalOpenAmt < v_Min)` |  |
| 759 | · `assign` |  |  |
| 763 | `assign` |  |  |
| 765 | `return` |  |  |

