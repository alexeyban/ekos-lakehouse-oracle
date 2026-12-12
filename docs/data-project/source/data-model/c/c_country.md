---
title: "C_COUNTRY"
order: 63
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d3e8af
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_COUNTRY

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Country`, access level 6 - System - Client.

## Columns

45 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_country_id` | Country | numeric(10,0) | PK → [C_COUNTRY](../../../source/data-model/c/c_country.md) | yes |  | Country |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `countrycode` | ISO Country Code | character(2) |  | yes |  | Upper-case two-letter alphanumeric ISO Country code according to ISO 3166-1 |
| `hasregion` | Country has Region | character(1) |  | yes | `Y` yes, `N` no | Country contains Regions; default `'N'::bpchar` |
| `regionname` | Region | character varying(60) |  |  |  | Name of the Region |
| `expressionphone` | Phone Format | character varying(20) |  |  |  | Format of the phone; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot;; ⚠️ may hold personal data (phone) |
| `displaysequence` | Address Print Format | character varying(20) |  | yes |  | Format for printing this Address |
| `expressionpostal` | Postal Code Format | character varying(20) |  |  |  | Format of the postal code; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot; |
| `haspostal_add` | Additional Postal code | character(1) |  | yes | `Y` yes, `N` no | Has Additional Postal Code; default `'N'::bpchar` |
| `expressionpostal_add` | Additional Postal Format | character varying(20) |  |  |  | Format of the value; Can contain fixed format elements, Variables: &quot;_lLoOaAcCa09&quot; |
| `ad_language` | Language | character varying(6) | → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) |  |  | Language for this entity |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record |
| `displaysequencelocal` | Local Address Format | character varying(20) |  |  |  | Format for printing this Address locally |
| `isaddresslinesreverse` | Reverse Address Lines | character(1) |  | yes | `Y` yes, `N` no | Print Address in reverse Order; named like personal data (postal address) but a yes/no flag; default `'N'::bpchar` |
| `isaddresslineslocalreverse` | Reverse Local Address Lines | character(1) |  | yes | `Y` yes, `N` no | Print Local Address in reverse Order; named like personal data (postal address) but a yes/no flag; default `'N'::bpchar` |
| `expressionbankroutingno` | Bank Routing No Format | character varying(20) |  |  |  | Format of the Bank Routing Number |
| `expressionbankaccountno` | Bank Account No Format | character varying(20) |  |  |  | Format of the Bank Account |
| `mediasize` | Media Size | character varying(40) |  |  |  | Java Media Size |
| `ispostcodelookup` |  | character(1) |  | yes |  | ⚠️ may hold personal data (postal address); default `'N'::bpchar` |
| `lookupclassname` |  | character varying(255) |  |  |  | ⚠️ may hold personal data (national id) |
| `lookupclientid` |  | character varying(50) |  |  |  |  |
| `lookuppassword` |  | character varying(50) |  |  |  | ⚠️ may hold personal data (credential) |
| `lookupurl` |  | character varying(100) |  |  |  |  |
| `allowcitiesoutoflist` | Allow Cities out of List | character(1) |  |  | `Y` yes, `N` no | A flag to allow cities, currently not in the list, to be entered; default `'Y'::bpchar` |
| `capturesequence` | Capture Sequence | character varying(60) |  |  |  | Capture Sequence |
| `c_country_uu` | C_Country_UU | character varying(36) |  |  |  | C_Country_UU; default `NULL::character varying` |
| `placeholderaddress1` | Placeholder for Address 1 | character varying(255) |  |  |  | Placeholder for Address 1; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `placeholderaddress2` | Placeholder for Address 2 | character varying(255) |  |  |  | Placeholder for Address 2; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `placeholderaddress3` | Placeholder for Address 3 | character varying(255) |  |  |  | Placeholder for Address 3; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `placeholderaddress4` | Placeholder for Address 4 | character varying(255) |  |  |  | Placeholder for Address 4; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `placeholderaddress5` | Placeholder for Address 5 | character varying(255) |  |  |  | Placeholder for Address 5; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `placeholdercity` | Placeholder for city | character varying(255) |  |  |  | Placeholder for city; default `NULL::character varying` |
| `placeholdercomments` | Placeholder for comments | character varying(255) |  |  |  | Placeholder for comments; default `NULL::character varying` |
| `placeholderpostal` | Placeholder for postal | character varying(255) |  |  |  | Placeholder for postal; default `NULL::character varying` |
| `placeholderpostal_add` | Placeholder for additional zip | character varying(255) |  |  |  | Placeholder for additional zip; default `NULL::character varying` |
| `m49code` | M49 Code | character varying(3) |  |  |  | Standard country codes for statistical use (M49) defined by the United Nations; default `NULL::character varying` |
| `isocountrycodealpha3` | ISO Alpha-3 Code | character varying(3) |  |  |  | ISO Alpha-3 country code - a three-letter code that represents a country name, which is usually more closely related to the country name; default `NULL::character varying` |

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

declared: read (all 6 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| routine | [nextBusinessDay](../../../source/logic/nextbusinessday.md) |
| routine | [nextbusinessday](../../../source/logic/nextbusinessday.md) |
| routine | `rv_bpartner` |
| routine | `rv_t_1099extract` |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_country.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
