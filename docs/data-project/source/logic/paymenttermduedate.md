---
title: "paymenttermduedate()"
order: 141
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.cb6695
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# paymenttermduedate()

A plpgsql function of the source database: it reads 1 table(s) and writes none, returns `timestamptz`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql`
- language: plpgsql · fidelity: statements · statements recovered: 10
- arguments: `in paymentterm_id numeric, in docdate timestamptz`
- returns: `timestamptz`
- also defined in `db/postgresql/functions/C_PaymentTerm_DueDate.sql` (plpgsql)
- also defined in `migration-historic/354a-360lts/postgresql/725_BF2819386.sql` (plpgsql)
- also defined in `db/oracle/functions/C_PaymentTerm_DueDate.sql` (plsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)

**Reads:** [C_PAYMENTTERM](../../source/data-model/c/c_paymentterm.md)

## Statements

| line | statement | condition |
|---|---|---|
| 1152 | `loop` |  |
| 1158 | · `if` | `(p.IsDueFixed = 'Y')` |
| 1159 | · · `assign` |  |
| 1160 | · · `assign` |  |
| 1161 | · · `assign` |  |
| 1162 | · · `assign` |  |
| 1163 | · · `if` | `(NoDays > p.FixMonthCutoff)` |
| 1164 | · · · `assign` |  |
| 1167 | · · `assign` |  |
| 1170 | `return` |  |

reads is given for 1 of 10 rows only: 1152 (c_paymentterm).

