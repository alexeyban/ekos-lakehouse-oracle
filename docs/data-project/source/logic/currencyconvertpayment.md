---
title: "currencyConvertPayment()"
order: 98
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.56624b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# currencyConvertPayment()

A plpgsql function of the source database: it reads 3 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/i7.1z/postgresql/202007211900_IDEMPIERE-4083.sql`
- language: plpgsql · fidelity: statements · statements recovered: 7
- arguments: `p_C_Payment_ID numeric, p_Currency_To_id numeric, p_Amt numeric default null, p_conversionDate timestamp with time zone default null`
- returns: `numeric`
- also defined in `migration/i7.1z/oracle/202007211900_IDEMPIERE-4083.sql` (plsql)
- also defined in `db/postgresql/functions/currencyConvertPayment.sql` (plpgsql)
- also defined in `db/oracle/functions/currencyConvertPayment.sql` (plsql)
- also defined in `migration/i7.1z/oracle/202010031940_IDEMPIERE-4083.sql` (plsql)
- also defined in `migration/i8.1z/postgresql/202011101712_IDEMPIERE-4083.sql` (plpgsql)
- also defined in `migration/i8.1z/oracle/202011101712_IDEMPIERE-4083.sql` (plsql)

**Reads:** [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md), [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md), [C_PAYMENT](../../source/data-model/c/c_payment.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 77 | `sql` |  | c_payment |
| 82 | `sql` |  | ad_clientinfo, c_acctschema |
| 88 | `if` | `v_BaseCurrency_ID=p_Currency_To_id AND Coalesce(v_CurrencyRate,0) > 0 AND Coalesce(v_ConvertedAmt,0) != 0 AND v_Currency_ID != p_Currency_To_id AND v_IsOverrideCurrencyRate='Y'` |  |
| 89 | · `if` | `p_Amt IS NULL` |  |
| 90 | · · `return` |  |  |
| 92 | · · `return` |  |  |
| 96 | `return` |  |  |

