---
title: "adempiere.paymenttermduedate()"
order: 51
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.239fc4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.paymenttermduedate()

A plpgsql function of the source database: it reads 1 table(s) and writes none, returns `timestamp with time zone`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/paymenttermduedate(paymentterm_id numeric, docdate timestamp with time zone)`
- language: plpgsql · fidelity: statements · statements recovered: 10
- arguments: `paymentterm_id numeric, docdate timestamp with time zone`
- returns: `timestamp with time zone`
- also defined in `migration-historic/353a-354a/postgresql/442_BF2710889_PaymentTermDueDate.sql` (plpgsql)

**Reads:** [C_PAYMENTTERM](../../source/data-model/c/c_paymentterm.md)

## Statements

| line | statement | condition |
|---|---|---|
| 30 | `loop` |  |
| 36 | · `if` | `(p.IsDueFixed = 'Y')` |
| 37 | · · `assign` |  |
| 38 | · · `assign` |  |
| 39 | · · `assign` |  |
| 40 | · · `assign` |  |
| 41 | · · `if` | `(NoDays > p.FixMonthCutoff)` |
| 42 | · · · `assign` |  |
| 45 | · · `assign` |  |
| 48 | `return` |  |

reads is given for 1 of 10 rows only: 30 (c_paymentterm).

