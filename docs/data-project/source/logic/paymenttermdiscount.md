---
title: "paymentTermDiscount()"
order: 140
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.ac11d6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# paymentTermDiscount()

A plsql function of the source database: it reads 5 table(s) and writes none, returns `NUMBER`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i2.0z/oracle/201406061832_IDEMPIERE-1856.sql`
- language: plsql · fidelity: statements · statements recovered: 20
- arguments: `Amount IN NUMBER, Currency_ID IN NUMBER, PaymentTerm_ID IN NUMBER, DocDate IN DATE, PayDate IN DATE`
- returns: `NUMBER`
- also defined in `migration-historic/320-330/oracle/006_BF_1721252_xe.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/postgresql/201403261215_IDEMPIERE-1856.sql` (plpgsql)
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `migration-historic/i2.0z/oracle/201403261215_IDEMPIERE-1856.sql` (plsql)
- also defined in `db/postgresql/functions/C_PaymentTerm_Discount.sql` (plpgsql)
- also defined in `db/oracle/functions/C_PaymentTerm_Discount.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201406061832_IDEMPIERE-1856.sql` (plpgsql)

**Reads:** [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md), [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md), [C_CURRENCY](../../source/data-model/c/c_currency.md), [C_PAYMENTTERM](../../source/data-model/c/c_paymentterm.md), [DUAL](../../source/data-model/other/dual.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 43 | `assign` |  |  |
| 44 | `if` | `(v_Currency = 0)` |  |
| 45 | · `sql` |  | ad_clientinfo, c_acctschema, c_paymentterm |
| 53 | `sql` |  | c_currency |
| 58 | `sql` |  | dual |
| 61 | `if` | `(Amount IS NULL OR PaymentTerm_ID IS NULL OR DocDate IS NULL)` |  |
| 62 | · `return` |  |  |
| 65 | `loop` |  |  |
| 67 | · `assign` |  |  |
| 68 | · `assign` |  |  |
| 71 | · `if` | `(p.IsNextBusinessDay='Y')` |  |
| 72 | · · `assign` |  |  |
| 73 | · · `assign` |  |  |
| 77 | · `if` | `(Discount1Date >= TRUNC(PayDate)) / (Discount2Date >= TRUNC(PayDate))` |  |
| 79 | · · `assign` |  |  |
| 83 | · · `assign` |  |  |
| 88 | `if` | `(Discount > -v_Min AND Discount < v_Min)` |  |
| 89 | · `assign` |  |  |
| 93 | `assign` |  |  |
| 95 | `return` |  |  |

