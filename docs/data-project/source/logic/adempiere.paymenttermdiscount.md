---
title: "adempiere.paymenttermdiscount()"
order: 50
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.359246
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.paymenttermdiscount()

A plpgsql function of the source database: it reads 4 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/paymenttermdiscount(amount numeric, currency_id numeric, paymentterm_id numeric, docdate timestamp with time zone, paydate timestamp with time zone)`
- language: plpgsql · fidelity: statements · statements recovered: 20
- arguments: `amount numeric, currency_id numeric, paymentterm_id numeric, docdate timestamp with time zone, paydate timestamp with time zone`
- returns: `numeric`

**Reads:** [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md), [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md), [C_CURRENCY](../../source/data-model/c/c_currency.md), [C_PAYMENTTERM](../../source/data-model/c/c_paymentterm.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 33 | `assign` |  |  |
| 34 | `if` | `(v_Currency = 0)` |  |
| 35 | · `sql` |  | ad_clientinfo, c_acctschema, c_paymentterm |
| 43 | `sql` |  | c_currency |
| 48 | `sql` |  |  |
| 51 | `if` | `(Amount IS NULL OR PaymentTerm_ID IS NULL OR DocDate IS NULL)` |  |
| 52 | · `return` |  |  |
| 55 | `loop` |  | c_paymentterm |
| 60 | · `assign` |  |  |
| 61 | · `assign` |  |  |
| 64 | · `if` | `(p.IsNextBusinessDay='Y')` |  |
| 65 | · · `assign` |  |  |
| 66 | · · `assign` |  |  |
| 70 | · `if` | `(Discount1Date >= TRUNC(PayDate)) / (Discount2Date >= TRUNC(PayDate))` |  |
| 71 | · · `assign` |  |  |
| 74 | · · `assign` |  |  |
| 79 | `if` | `(Discount > -v_Min AND Discount < v_Min)` |  |
| 80 | · `assign` |  |  |
| 84 | `assign` |  |  |
| 86 | `return` |  |  |

