---
title: "adempiere.currencyrate()"
order: 24
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.d6ff7e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# adempiere.currencyrate()

A plpgsql function of the source database: it reads 3 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `postgres://idempiere-db/adempiere/function/currencyrate(p_curfrom_id numeric, p_curto_id numeric, p_convdate timestamp with time zone, p_conversiontype_id numeric, p_client_id numeric, p_org_id numeric)`
- language: plpgsql · fidelity: statements · statements recovered: 48
- arguments: `p_curfrom_id numeric, p_curto_id numeric, p_convdate timestamp with time zone, p_conversiontype_id numeric, p_client_id numeric, p_org_id numeric`
- returns: `numeric`

**Reads:** [C_CONVERSIONTYPE](../../source/data-model/c/c_conversiontype.md), [C_CONVERSION_RATE](../../source/data-model/c/c_conversion_rate.md), [C_CURRENCY](../../source/data-model/c/c_currency.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 26 | `block` |  |  |
| 49 | · `if` | `(p_CurFrom_ID = p_CurTo_ID)` |  |
| 50 | · · `return` |  |  |
| 53 | · `if` | `(p_ConvDate IS NOT NULL)` |  |
| 54 | · · `assign` |  |  |
| 57 | · `if` | `(p_ConversionType_ID IS NULL OR p_ConversionType_ID = 0)` |  |
| 58 | · · `block` |  |  |
| 59 | · · · `sql` |  | c_conversiontype |
| 67 | · · · `raise` |  |  |
| 70 | · · `assign` |  |  |
| 74 | · `sql` |  | c_currency |
| 79 | · `if` | `(cf_IsEuro IS NULL)` |  |
| 80 | · · `raise` |  |  |
| 81 | · · `return` |  |  |
| 83 | · `sql` |  | c_currency |
| 88 | · `if` | `(ct_IsEuro IS NULL)` |  |
| 89 | · · `raise` |  |  |
| 90 | · · `return` |  |  |
| 94 | · `if` | `(cf_IsEuro = 'Y' AND ct_IsEMUMember ='Y' AND v_ConvDate >= ct_EMUEntryDate)` |  |
| 95 | · · `return` |  |  |
| 99 | · `if` | `(ct_IsEuro = 'Y' AND cf_IsEMUMember ='Y' AND v_ConvDate >= cf_EMUEntryDate)` |  |
| 100 | · · `return` |  |  |
| 104 | · `if` | `(cf_IsEMUMember = 'Y' AND cf_IsEMUMember ='Y'<br>			AND v_ConvDate >= cf_EMUEntryDate AND v_ConvDate >= ct_EMUEntryDate)` |  |
| 106 | · · `return` |  |  |
| 110 | · `assign` |  |  |
| 111 | · `assign` |  |  |
| 114 | · `if` | `((cf_isEMUMember = 'Y' AND v_ConvDate >= cf_EMUEntryDate)<br>	  OR (ct_isEMUMember = 'Y' AND v_ConvDate >= ct_EMUEntryDate))` |  |
| 116 | · · `sql` |  | c_currency |
| 121 | · · `if` | `(v_CurrencyEuro IS NULL)` |  |
| 122 | · · · `raise` |  |  |
| 123 | · · · `return` |  |  |
| 125 | · · `if` | `(cf_isEMUMember = 'Y' AND v_ConvDate >= cf_EMUEntryDate)` |  |
| 126 | · · · `assign` |  |  |
| 128 | · · · `assign` |  |  |
| 134 | · `block` |  |  |
| 135 | · · `loop` |  | c_conversion_rate |
| 143 | · · · `assign` |  |  |
| 144 | · · · `exit` |  |  |
| 148 | · `if` | `(v_Rate IS NULL)` |  |
| 149 | · · `raise` |  |  |
| 150 | · · `return` |  |  |
| 154 | · `if` | `(cf_isEMUMember = 'Y' AND v_ConvDate >= cf_EMUEntryDate)` |  |
| 155 | · · `return` |  |  |
| 159 | · `if` | `(ct_isEMUMember = 'Y' AND v_ConvDate >= ct_EMUEntryDate)` |  |
| 160 | · · `return` |  |  |
| 163 | · `return` |  |  |
| 166 | · `raise` |  |  |
| 167 | · `return` |  |  |

