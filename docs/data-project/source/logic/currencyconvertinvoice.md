---
title: "currencyConvertInvoice()"
order: 97
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.ed932e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# currencyConvertInvoice()

A plpgsql function of the source database: it reads 3 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration/i7.1z/postgresql/202007212000_IDEMPIERE-4083.sql`
- language: plpgsql · fidelity: statements · statements recovered: 5
- arguments: `p_c_invoice_id numeric, p_currency_to_id numeric, p_amt numeric DEFAULT NULL::numeric, p_conversiondate timestamp with time zone DEFAULT NULL::timestamp with time zone`
- returns: `numeric`
- also defined in `migration/i7.1z/oracle/202007212000_IDEMPIERE-4083.sql` (plsql)
- also defined in `migration/i7.1z/oracle/202010031940_IDEMPIERE-4083.sql` (plsql)
- also defined in `db/postgresql/functions/currencyConvertInvoice.sql` (plpgsql)
- also defined in `db/oracle/functions/currencyConvertInvoice.sql` (plsql)

**Reads:** [AD_CLIENTINFO](../../source/data-model/ad/ad_clientinfo.md), [C_ACCTSCHEMA](../../source/data-model/c/c_acctschema.md), [C_INVOICE](../../source/data-model/c/c_invoice.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 77 | `sql` |  | c_invoice |
| 82 | `sql` |  | ad_clientinfo, c_acctschema |
| 88 | `if` | `v_BaseCurrency_ID=p_Currency_To_id AND Coalesce(v_CurrencyRate,0) > 0 AND v_Currency_ID != p_Currency_To_id AND v_IsOverrideCurrencyRate='Y'` |  |
| 89 | · `return` |  |  |
| 92 | `return` |  |  |

