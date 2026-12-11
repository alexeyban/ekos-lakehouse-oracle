---
title: "C_COUNTRY"
order: 63
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6e51d1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_COUNTRY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Country`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_country_id` | numeric(10,0) | PK | yes | Country |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `countrycode` | character(2) |  | yes | ISO Country Code |  |  |  |
| `hasregion` | character(1) |  | yes | Country has Region |  |  |  |
| `regionname` | character varying(60) |  |  | Region |  |  |  |
| `expressionphone` | character varying(20) |  |  | Phone Format |  |  |  |
| `displaysequence` | character varying(20) |  | yes | Address Print Format |  |  |  |
| `expressionpostal` | character varying(20) |  |  | Postal Code Format |  |  |  |
| `haspostal_add` | character(1) |  | yes | Additional Postal code |  |  |  |
| `expressionpostal_add` | character varying(20) |  |  | Additional Postal Format |  |  |  |
| `ad_language` | character varying(6) |  |  | Language |  |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `displaysequencelocal` | character varying(20) |  |  | Local Address Format |  |  |  |
| `isaddresslinesreverse` | character(1) |  | yes | Reverse Address Lines |  |  |  |
| `isaddresslineslocalreverse` | character(1) |  | yes | Reverse Local Address Lines |  |  |  |
| `expressionbankroutingno` | character varying(20) |  |  | Bank Routing No Format |  |  |  |
| `expressionbankaccountno` | character varying(20) |  |  | Bank Account No Format |  |  |  |
| `mediasize` | character varying(40) |  |  | Media Size |  |  |  |
| `ispostcodelookup` | character(1) |  | yes |  |  |  |  |
| `lookupclassname` | character varying(255) |  |  |  |  |  |  |
| `lookupclientid` | character varying(50) |  |  |  |  |  |  |
| `lookuppassword` | character varying(50) |  |  |  |  |  |  |
| `lookupurl` | character varying(100) |  |  |  |  |  |  |
| `allowcitiesoutoflist` | character(1) |  |  | Allow Cities out of List |  |  |  |
| `capturesequence` | character varying(60) |  |  | Capture Sequence |  |  |  |
| `c_country_uu` | character varying(36) |  |  | C_Country_UU |  |  |  |
| `placeholderaddress1` | character varying(255) |  |  | Placeholder for Address 1 |  |  |  |
| `placeholderaddress2` | character varying(255) |  |  | Placeholder for Address 2 |  |  |  |
| `placeholderaddress3` | character varying(255) |  |  | Placeholder for Address 3 |  |  |  |
| `placeholderaddress4` | character varying(255) |  |  | Placeholder for Address 4 |  |  |  |
| `placeholderaddress5` | character varying(255) |  |  | Placeholder for Address 5 |  |  |  |
| `placeholdercity` | character varying(255) |  |  | Placeholder for city |  |  |  |
| `placeholdercomments` | character varying(255) |  |  | Placeholder for comments |  |  |  |
| `placeholderpostal` | character varying(255) |  |  | Placeholder for postal |  |  |  |
| `placeholderpostal_add` | character varying(255) |  |  | Placeholder for additional zip |  |  |  |
| `m49code` | character varying(3) |  |  | M49 Code |  |  |  |
| `isocountrycodealpha3` | character varying(3) |  |  | ISO Alpha-3 Code |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_country.c_country_allowcitiesoutoflist_check` | `allowcitiesoutoflist = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_country.c_country_haspostal_add_check` | `haspostal_add = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_country.c_country_hasregion_check` | `hasregion = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_country.c_country_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_country.c_country_ispostcodelookup_check` | `ispostcodelookup = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_country.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | c_country.ad_language → ad_language.ad_language | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_country.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_country.c_country_id → c_country.c_country_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_country.c_currency_id → c_currency.c_currency_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_CITY](../../../source/data-model/c/c_city.md) | c_city.c_country_id → c_country.c_country_id | NO ACTION |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_country.c_country_id → c_country.c_country_id | NO ACTION |
| [C_COUNTRYGROUPCOUNTRY](../../../source/data-model/c/c_countrygroupcountry.md) | c_countrygroupcountry.c_country_id → c_country.c_country_id | NO ACTION |
| [C_COUNTRY_TRL](../../../source/data-model/c/c_country_trl.md) | c_country_trl.c_country_id → c_country.c_country_id | CASCADE |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | c_location.c_country_id → c_country.c_country_id | NO ACTION |
| [C_NONBUSINESSDAY](../../../source/data-model/c/c_nonbusinessday.md) | c_nonbusinessday.c_country_id → c_country.c_country_id | NO ACTION |
| [C_REGION](../../../source/data-model/c/c_region.md) | c_region.c_country_id → c_country.c_country_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_tax.c_country_id → c_country.c_country_id | NO ACTION |
| `I_BPARTNER` | i_bpartner.c_country_id → c_country.c_country_id | SET NULL |
| `I_INVOICE` | i_invoice.c_country_id → c_country.c_country_id | SET NULL |
| `I_ORDER` | i_order.c_country_id → c_country.c_country_id | SET NULL |
| [M_COMMODITYSHIPMENT](../../../source/data-model/m/m_commodityshipment.md) | m_commodityshipment.countryofmanufacture_id → c_country.c_country_id | NO ACTION |
| [M_FREIGHT](../../../source/data-model/m/m_freight.md) | m_freight.c_country_id → c_country.c_country_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_COUNTRY : ""
  AD_LANGUAGE ||--o{ C_COUNTRY : ""
  AD_ORG ||--o{ C_COUNTRY : ""
  C_COUNTRY ||--o{ C_CITY : ""
  C_COUNTRY ||--o{ C_COUNTRY : ""
  C_COUNTRY ||--o{ C_COUNTRYGROUPCOUNTRY : ""
  C_COUNTRY ||--o{ C_COUNTRY_TRL : ""
  C_COUNTRY ||--o{ C_LOCATION : ""
  C_COUNTRY ||--o{ C_NONBUSINESSDAY : ""
  C_COUNTRY ||--o{ C_REGION : ""
  C_COUNTRY ||--o{ C_TAX : ""
  C_COUNTRY ||--o{ I_BPARTNER : ""
  C_COUNTRY ||--o{ I_INVOICE : ""
  C_COUNTRY ||--o{ I_ORDER : ""
  C_COUNTRY ||--o{ M_COMMODITYSHIPMENT : ""
  C_COUNTRY ||--o{ M_FREIGHT : ""
  C_CURRENCY ||--o{ C_COUNTRY : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | [nextBusinessDay](../../../source/logic/nextbusinessday.md) | read |  |  |
| routine | [nextbusinessday](../../../source/logic/nextbusinessday.md) | read |  |  |
| routine | `rv_bpartner` | read |  |  |
| routine | `rv_t_1099extract` | read |  |  |

## Schema history

109 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-12-26T13:58 | iD12 | `add_column` | M49Code | IDEMPIERE-6349 |
| 2024-12-26T13:58 | iD12 | `add_column` | ISOCountryCodeAlpha3 | IDEMPIERE-6349 |
| 2024-12-26T13:58 | iD12 | `add_column` | M49Code | IDEMPIERE-6349 |
| 2024-12-26T13:58 | iD12 | `add_column` | ISOCountryCodeAlpha3 | IDEMPIERE-6349 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.c_country.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
