---
title: "adempiere.currencyconvertpayment()"
order: 23
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.487afc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.currencyconvertpayment()

A plpgsql function of the source database: it reads 3 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/currencyconvertpayment(p_c_payment_id numeric, p_currency_to_id numeric, p_amt numeric, p_conversiondate timestamp with time zone)`
- language: plpgsql · fidelity: statements · statements recovered: 7
- arguments: `p_c_payment_id numeric, p_currency_to_id numeric, p_amt numeric DEFAULT NULL::numeric, p_conversiondate timestamp with time zone DEFAULT NULL::timestamp with time zone`
- returns: `numeric`

**Reads:** [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md), [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md), `C_PAYMENT_V`

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 17 | `sql` |  | c_payment_v |
| 22 | `sql` |  | ad_clientinfo, c_acctschema |
| 28 | `if` | `v_BaseCurrency_ID=p_Currency_To_id AND Coalesce(v_CurrencyRate,0) > 0 AND Coalesce(v_ConvertedAmt,0) != 0 AND v_Currency_ID != p_Currency_To_id AND v_IsOverrideCurrencyRate='Y'` |  |
| 29 | · `if` | `p_Amt IS NULL` |  |
| 30 | · · `return` |  |  |
| 32 | · · `return` |  |  |
| 36 | `return` |  |  |

