---
title: "adempiere.get1099bucket()"
order: 31
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.a47af7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.get1099bucket()

A plpgsql function of the source database: it reads 4 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/get1099bucket(p_cbpartner_id numeric, p_cut_date timestamp with time zone, p_bucket numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 2
- arguments: `p_cbpartner_id numeric, p_cut_date timestamp with time zone, p_bucket numeric`
- returns: `numeric`

**Reads:** [C_1099BOX](../../source/data-model/c/c_1099box.md), [C_DOCTYPE](../../source/data-model/c/c_doctype.md), [C_INVOICE](../../source/data-model/c/c_invoice.md), [C_INVOICELINE](../../source/data-model/c/c_invoiceline.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 19 | `sql` |  | c_1099box, c_doctype, c_invoice, c_invoiceline |  |
| 36 | `return` |  |  |  |

