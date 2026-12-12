---
title: "currencyRate()"
order: 99
ekos_generated: true
ekos_estate_version: 5
doc_id: SRC-LOGIC
purpose: "Routines, views and triggers of the source and what they read and write."
owner: "Data Architect"
status: generated
version: 2.e48e9c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# currencyRate()

A plpgsql function of the source database: it reads 3 table(s) and writes none, returns `numeric`. Below: where it is defined, the tables it uses and its statements in order.

- defined in: `migration-historic/i2.0z/postgresql/201410231928_IDEMPIERE-2269.sql`
- language: plpgsql · fidelity: statements · statements recovered: 48
- arguments: `p_CurFrom_ID		NUMERIC, p_CurTo_ID		NUMERIC, p_ConvDate		timestamp with time zone, p_ConversionType_ID	NUMERIC, p_Client_ID		NUMERIC, p_Org_ID		NUMERIC`
- returns: `numeric`
- also defined in `migration-historic/352a-353a/postgresql/315_replace_pljava_for34.sql` (plpgsql)
- also defined in `migration/iD10/postgresql/202305311700_IDEMPIERE-5748.sql` (plpgsql)
- also defined in `migration-historic/313-314/016_Recreate_C_Currency_Rate.sql` (plpgsql)
- also defined in `db/postgresql/functions/C_Currency_Rate.sql` (plpgsql)
- also defined in `migration-historic/353a-354a/postgresql/391_C_Currency_Rate.sql` (plpgsql)
- also defined in `migration-historic/353a-354a/oracle/512_BF2830154_currencyConvert.sql` (plsql)
- also defined in `migration-historic/i2.0z/oracle/201410231928_IDEMPIERE-2269.sql` (plsql)
- also defined in `migration-historic/i2.0z/postgresql/201405301149_IDEMPIERE-1953.sql` (plpgsql)
- also defined in `db/oracle/functions/C_Currency_Rate.sql` (plsql)
- also defined in `migration/iD10/oracle/202305311700_IDEMPIERE-5748.sql` (plsql)

**Reads:** [C_CONVERSIONTYPE](../../source/data-model/c/c_conversiontype.md), [C_CONVERSION_RATE](../../source/data-model/c/c_conversion_rate.md), [C_CURRENCY](../../source/data-model/c/c_currency.md)

## Statements

| line | statement | condition | reads |
|---|---|---|---|
| 45 | `block` |  |  |
| 68 | · `if` | `(p_CurFrom_ID = p_CurTo_ID)` |  |
| 69 | · · `return` |  |  |
| 72 | · `if` | `(p_ConvDate IS NOT NULL)` |  |
| 73 | · · `assign` |  |  |
| 76 | · `if` | `(p_ConversionType_ID IS NULL OR p_ConversionType_ID = 0)` |  |
| 77 | · · `block` |  |  |
| 78 | · · · `sql` |  | c_conversiontype |
| 86 | · · · `raise` |  |  |
| 89 | · · `assign` |  |  |
| 93 | · `sql` |  | c_currency |
| 98 | · `if` | `(cf_IsEuro IS NULL)` |  |
| 99 | · · `raise` |  |  |
| 100 | · · `return` |  |  |
| 102 | · `sql` |  | c_currency |
| 107 | · `if` | `(ct_IsEuro IS NULL)` |  |
| 108 | · · `raise` |  |  |
| 109 | · · `return` |  |  |
| 113 | · `if` | `(cf_IsEuro = 'Y' AND ct_IsEMUMember ='Y' AND v_ConvDate >= ct_EMUEntryDate)` |  |
| 114 | · · `return` |  |  |
| 118 | · `if` | `(ct_IsEuro = 'Y' AND cf_IsEMUMember ='Y' AND v_ConvDate >= cf_EMUEntryDate)` |  |
| 119 | · · `return` |  |  |
| 123 | · `if` | `(cf_IsEMUMember = 'Y' AND cf_IsEMUMember ='Y'<br>			AND v_ConvDate >= cf_EMUEntryDate AND v_ConvDate >= ct_EMUEntryDate)` |  |
| 125 | · · `return` |  |  |
| 129 | · `assign` |  |  |
| 130 | · `assign` |  |  |
| 133 | · `if` | `((cf_isEMUMember = 'Y' AND v_ConvDate >= cf_EMUEntryDate)<br>	  OR (ct_isEMUMember = 'Y' AND v_ConvDate >= ct_EMUEntryDate))` |  |
| 135 | · · `sql` |  | c_currency |
| 140 | · · `if` | `(v_CurrencyEuro IS NULL)` |  |
| 141 | · · · `raise` |  |  |
| 142 | · · · `return` |  |  |
| 144 | · · `if` | `(cf_isEMUMember = 'Y' AND v_ConvDate >= cf_EMUEntryDate)` |  |
| 145 | · · · `assign` |  |  |
| 147 | · · · `assign` |  |  |
| 153 | · `block` |  |  |
| 154 | · · `loop` |  | c_conversion_rate |
| 162 | · · · `assign` |  |  |
| 163 | · · · `exit` |  |  |
| 167 | · `if` | `(v_Rate IS NULL)` |  |
| 168 | · · `raise` |  |  |
| 169 | · · `return` |  |  |
| 173 | · `if` | `(cf_isEMUMember = 'Y' AND v_ConvDate >= cf_EMUEntryDate)` |  |
| 174 | · · `return` |  |  |
| 178 | · `if` | `(ct_isEMUMember = 'Y' AND v_ConvDate >= ct_EMUEntryDate)` |  |
| 179 | · · `return` |  |  |
| 182 | · `return` |  |  |
| 185 | · `raise` |  |  |
| 186 | · `return` |  |  |

