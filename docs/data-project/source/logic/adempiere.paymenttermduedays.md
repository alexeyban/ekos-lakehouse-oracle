---
title: "adempiere.paymenttermduedays()"
order: 52
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.026463
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.paymenttermduedays()

A plpgsql function of the source database: it reads 1 table(s) and writes none, returns `integer`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/paymenttermduedays(paymentterm_id numeric, docdate timestamp with time zone, paydate timestamp with time zone)`
- language: plpgsql · fidelity: statements · statements recovered: 33
- arguments: `paymentterm_id numeric, docdate timestamp with time zone, paydate timestamp with time zone`
- returns: `integer`

**Reads:** [C_PAYMENTTERM](../../source/data-model/c/c_paymentterm.md)

## Statements

| line | statement | condition |
|---|---|---|
| 40 | `if` | `PaymentTerm_ID = 0 OR DocDate IS NULL` |
| 41 | · `return` |  |
| 44 | `assign` |  |
| 45 | `if` | `v_PayDate IS NULL` |
| 46 | · `assign` |  |
| 49 | `loop` |  |
| 56 | · `if` | `(p.IsDueFixed = 'Y')` |
| 57 | · · `assign` |  |
| 58 | · · `assign` |  |
| 59 | · · `assign` |  |
| 60 | · · `assign` |  |
| 62 | · · `if` | `(NoDays > p.FixMonthCutoff)` |
| 63 | · · · `assign` |  |
| 67 | · · `assign` |  |
| 68 | · · `assign` |  |
| 71 | · · `if` | `p.FixMonthCutoff > MaxDayCut` |
| 73 | · · · `assign` |  |
| 77 | · · · `assign` |  |
| 81 | · · `assign` |  |
| 82 | · · `if` | `DocDate > calDueDate` |
| 83 | · · · `assign` |  |
| 84 | · · · `raise` |  |
| 87 | · · `assign` |  |
| 90 | · · `assign` |  |
| 93 | · · `if` | `(p.FixMonthDay > MaxDay)               <br>			   OR (p.FixMonthDay >= 30 AND MaxDay > p.FixMonthDay)` |
| 95 | · · · `assign` |  |
| 98 | · · · `assign` |  |
| 101 | · · `assign` |  |
| 104 | · · `assign` |  |
| 108 | `if` | `DueDate IS NULL` |
| 109 | · `return` |  |
| 113 | `assign` |  |
| 114 | `return` |  |

reads is given for 1 of 33 rows only: 49 (c_paymentterm).

