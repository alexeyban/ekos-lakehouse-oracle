---
title: "invoiceWriteOff()"
order: 126
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.585848
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# invoiceWriteOff()

A plsql function of the source database: it reads 1 table(s) and writes none, returns `NUMBER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/i4.1/oracle/201701131446_IDEMPIERE-3279.sql`
- language: plsql · fidelity: statements · statements recovered: 7
- arguments: `p_C_Invoice_ID IN NUMBER`
- returns: `NUMBER`
- also defined in `migration/i4.1/postgresql/201701131446_IDEMPIERE-3279.sql` (plpgsql)
- also defined in `db/oracle/functions/C_Invoice_WriteOff.sql` (plsql)
- also defined in `db/postgresql/functions/C_Invoice_WriteOff.sql` (plpgsql)

**Reads:** [C_INVOICE](../../source/data-model/c/c_invoice.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 188 | `sql` |  | c_invoice |
| 189 | `assign` |  |  |
| 190 | `if` | `LENGTH(custom_function) > 0` |  |
| 192 | · `assign` |  |  |
| 193 | · `dynamic_execute` |  |  |
| 195 | · `assign` |  |  |
| 197 | `return` |  |  |

