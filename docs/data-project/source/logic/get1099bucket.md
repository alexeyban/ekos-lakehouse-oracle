---
title: "get1099bucket()"
order: 117
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.5d153f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# get1099bucket()

A plpgsql function of the source database: it reads 4 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i1.0a-i1.0b/postgresql/201303181330_IDEMPIERE-764.sql`
- language: plpgsql · fidelity: statements · statements recovered: 2
- arguments: `p_cbpartner_id   IN   numeric, p_cut_date       IN   timestamp with time zone, p_bucket         IN   numeric`
- returns: `numeric`
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `db/oracle/functions/get1099bucket.sql` (plsql)
- also defined in `migration-historic/i1.0a-i1.0b/oracle/201303181330_IDEMPIERE-764.sql` (plsql)
- also defined in `db/postgresql/functions/get1099bucket.sql` (plpgsql)

**Reads:** [C_1099BOX](../../source/data-model/c/c_1099box.md), [C_DOCTYPE](../../source/data-model/c/c_doctype.md), [C_INVOICE](../../source/data-model/c/c_invoice.md), [C_INVOICELINE](../../source/data-model/c/c_invoiceline.md)

## Statements

| line | statement | condition | reads | writes |
|---|---|---|---|---|
| 124 | `sql` |  | c_1099box, c_doctype, c_invoice, c_invoiceline |  |
| 141 | `return` |  |  |  |

