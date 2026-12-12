---
title: "invoiceOpen()"
order: 122
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.071f4c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# invoiceOpen()

A plpgsql function of the source database: it reads 4 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql`
- language: plpgsql · fidelity: statements · statements recovered: 23
- arguments: `p_C_Invoice_ID	            IN	NUMERIC, p_C_InvoicePaySchedule_ID   IN  NUMERIC`
- returns: `numeric`
- also defined in `db/postgresql/functions/C_Invoice_Open.sql` (plpgsql)
- also defined in `migration-historic/353a-354a/postgresql/482_BF2804321_InvoiceOpen.sql` (plpgsql)
- also defined in `migration-historic/315-316/oracle/005_fix_INVOICEOPEN.sql` (plsql)
- also defined in `migration-historic/i2.0z/oracle/201403261215_IDEMPIERE-1856.sql` (plsql)
- also defined in `db/oracle/functions/C_Invoice_Open.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)

**Reads:** [C_ALLOCATIONHDR](../../source/data-model/c/c_allocationhdr.md), [C_ALLOCATIONLINE](../../source/data-model/c/c_allocationline.md), [C_INVOICEPAYSCHEDULE](../../source/data-model/c/c_invoicepayschedule.md), `C_INVOICE_V`

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 1007 | `block` |  |  |
| 1008 | · `sql` |  | c_invoice_v |
| 1014 | · `raise` |  |  |
| 1015 | · `return` |  |  |
| 1019 | `loop` |  | c_allocationhdr, c_allocationline |
| 1028 | · `assign` |  |  |
| 1029 | · `assign` |  |  |
| 1033 | · `raise` |  |  |
| 1037 | `if` | `(p_C_InvoicePaySchedule_ID > 0)` |  |
| 1038 | · `assign` |  |  |
| 1039 | · `loop` |  | c_invoicepayschedule |
| 1046 | · · `if` | `(s.C_InvoicePaySchedule_ID = p_C_InvoicePaySchedule_ID)` |  |
| 1047 | · · · `assign` |  |  |
| 1048 | · · · `if` | `(s.DueAmt - v_Remaining < 0)` |  |
| 1049 | · · · · `assign` |  |  |
| 1052 | · · · `assign` |  |  |
| 1053 | · · · `if` | `(v_Remaining < 0)` |  |
| 1054 | · · · · `assign` |  |  |
| 1059 | · `assign` |  |  |
| 1064 | `if` | `(v_TotalOpenAmt BETWEEN -0.00999 AND 0.00999)` |  |
| 1065 | · `assign` |  |  |
| 1069 | `assign` |  |  |
| 1070 | `return` |  |  |

