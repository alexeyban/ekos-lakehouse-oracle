---
title: "C_LOCATION"
order: 107
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c84c36
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_LOCATION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Location`, access level 7 - System - Client - Org.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_location_id` | Address | numeric(10,0) | PK | yes | Location or Address |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `address1` | Address 1 | character varying(60) |  |  | Address line 1 for this location; ⚠️ may hold personal data (postal address) |
| `address2` | Address 2 | character varying(60) |  |  | Address line 2 for this location; ⚠️ may hold personal data (postal address) |
| `city` | City | character varying(60) |  |  | Identifies a City |
| `postal` | ZIP | character varying(10) |  |  | Postal code |
| `postal_add` | Additional Zip | character varying(10) |  |  | Additional ZIP or Postal code |
| `c_country_id` | Country | numeric(10,0) | → [C_COUNTRY](../../../source/data-model/c/c_country.md) | yes | Country |
| `c_region_id` | Region | numeric(10,0) | → [C_REGION](../../../source/data-model/c/c_region.md) |  | Identifies a geographical Region |
| `c_city_id` | City | numeric(10,0) | → [C_CITY](../../../source/data-model/c/c_city.md) |  | City |
| `regionname` | Region | character varying(40) |  |  | Name of the Region |
| `address3` | Address 3 | character varying(60) |  |  | Address Line 3 for the location; ⚠️ may hold personal data (postal address) |
| `address4` | Address 4 | character varying(60) |  |  | Address Line 4 for the location; ⚠️ may hold personal data (postal address) |
| `c_location_uu` | C_Location_UU | character varying(36) |  |  | C_Location_UU; default `NULL::character varying` |
| `validateaddress` | Validate Address | character(1) |  |  | Validate Address; ⚠️ may hold personal data (postal address); default `NULL::bpchar` |
| `result` | Result | character varying(2000) |  |  | Result of the action taken; default `NULL::character varying` |
| `isvalid` | Valid | character(1) |  |  | Element is valid; default `'N'::bpchar` |
| `c_addressvalidation_id` | Address Validation | numeric(10,0) | → [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) |  | Address Validation; ⚠️ may hold personal data (postal address); default `NULL::numeric` |
| `address5` | Address 5 | character varying(60) |  |  | Address Line 5 for the location; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `comments` | Comments | character varying(2000) |  |  | Comments or additional information; default `NULL::character varying` |

values is given for 2 of 26 rows only: `isactive` (`Y` yes, `N` no); `isvalid` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_location.c_location_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_location.c_location_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_location.ad_client_id → ad_client.ad_client_id |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_location.ad_org_id → ad_org.ad_org_id |
| [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | c_location.c_addressvalidation_id → c_addressvalidation.c_addressvalidation_id |
| [C_CITY](../../../source/data-model/c/c_city.md) | c_location.c_city_id → c_city.c_city_id |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_location.c_country_id → c_country.c_country_id |
| [C_REGION](../../../source/data-model/c/c_region.md) | c_location.c_region_id → c_region.c_region_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ORGINFO](../../../source/data-model/ad/ad_orginfo.md) | ad_orginfo.c_location_id → c_location.c_location_id | NO ACTION |
| [AD_REGISTRATION](../../../source/data-model/ad/ad_registration.md) | ad_registration.c_location_id → c_location.c_location_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_user.bp_location_id → c_location.c_location_id | NO ACTION |
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.c_location_id → c_location.c_location_id | NO ACTION |
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change.c_location_id → c_location.c_location_id | NO ACTION |
| [C_ACCTSCHEMA_ELEMENT](../../../source/data-model/c/c_acctschema_element.md) | c_acctschema_element.c_location_id → c_location.c_location_id | NO ACTION |
| [C_ADDRESSTRANSACTION](../../../source/data-model/c/c_addresstransaction.md) | c_addresstransaction.c_location_id → c_location.c_location_id | NO ACTION |
| [C_BANK](../../../source/data-model/c/c_bank.md) | c_bank.c_location_id → c_location.c_location_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_bpartner_location.c_location_id → c_location.c_location_id | NO ACTION |
| [C_VALIDCOMBINATION](../../../source/data-model/c/c_validcombination.md) | c_validcombination.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [FACT_ACCT_SUMMARY](../../../source/data-model/fact/fact_acct_summary.md) | fact_acct_summary.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [GL_DISTRIBUTION](../../../source/data-model/gl/gl_distribution.md) | gl_distribution.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [GL_DISTRIBUTIONLINE](../../../source/data-model/gl/gl_distributionline.md) | gl_distributionline.c_locfrom_id → c_location.c_location_id | NO ACTION |
| [GL_JOURNALLINE](../../../source/data-model/gl/gl_journalline.md) | gl_journalline.c_locfrom_id → c_location.c_location_id | NO ACTION |
| `I_ASSET` | i_asset.c_location_id → c_location.c_location_id | NO ACTION |
| `I_FAJOURNAL` | i_fajournal.c_locfrom_id → c_location.c_location_id | NO ACTION |
| `I_GLJOURNAL` | i_gljournal.c_locfrom_id → c_location.c_location_id | SET NULL |
| `I_INVOICE` | i_invoice.c_location_id → c_location.c_location_id | SET NULL |
| `I_ORDER` | i_order.c_location_id → c_location.c_location_id | SET NULL |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_warehouse.c_location_id → c_location.c_location_id | NO ACTION |
| [PA_REPORTCOLUMN](../../../source/data-model/pa/pa_reportcolumn.md) | pa_reportcolumn.c_location_id → c_location.c_location_id | NO ACTION |
| [PA_REPORTSOURCE](../../../source/data-model/pa/pa_reportsource.md) | pa_reportsource.c_location_id → c_location.c_location_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_LOCATION : ""
  AD_ORG ||--o{ C_LOCATION : ""
  C_ADDRESSVALIDATION ||--o{ C_LOCATION : ""
  C_CITY ||--o{ C_LOCATION : ""
  C_COUNTRY ||--o{ C_LOCATION : ""
  C_LOCATION ||--o{ AD_ORGINFO : ""
  C_LOCATION ||--o{ AD_REGISTRATION : ""
  C_LOCATION ||--o{ AD_USER : ""
  C_LOCATION ||--o{ A_ASSET : ""
  C_LOCATION ||--o{ A_ASSET_CHANGE : ""
  C_LOCATION ||--o{ C_ACCTSCHEMA_ELEMENT : ""
  C_LOCATION ||--o{ C_ADDRESSTRANSACTION : ""
  C_LOCATION ||--o{ C_BANK : ""
  C_LOCATION ||--o{ C_BPARTNER_LOCATION : ""
  C_LOCATION ||--o{ C_VALIDCOMBINATION : ""
  C_LOCATION ||--o{ FACT_ACCT : ""
  C_LOCATION ||--o{ FACT_ACCT_SUMMARY : ""
  C_LOCATION ||--o{ GL_DISTRIBUTION : ""
  C_LOCATION ||--o{ GL_DISTRIBUTIONLINE : ""
  C_LOCATION ||--o{ GL_JOURNALLINE : ""
  C_LOCATION ||--o{ I_ASSET : ""
  C_LOCATION ||--o{ I_FAJOURNAL : ""
  C_LOCATION ||--o{ I_GLJOURNAL : ""
  C_LOCATION ||--o{ I_INVOICE : ""
  C_LOCATION ||--o{ I_ORDER : ""
  C_LOCATION ||--o{ M_WAREHOUSE : ""
  C_LOCATION ||--o{ PA_REPORTCOLUMN : ""
  C_LOCATION ||--o{ PA_REPORTSOURCE : ""
  C_REGION ||--o{ C_LOCATION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 19 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| routine | `C_ORDER_HEADER_V` |
| routine | `C_ORDER_HEADER_VT` |
| routine | `M_INOUT_HEADER_V` |
| routine | `M_INOUT_HEADER_VT` |
| routine | `c_dunning_header_v` |
| routine | `c_dunning_header_vt` |
| routine | `c_invoice_header_v` |
| routine | `c_invoice_header_vt` |
| routine | `c_order_header_v` |
| routine | `c_order_header_vt` |
| routine | `dd_order_header_v` |
| routine | `dd_order_header_vt` |
| routine | `m_inout_header_v` |
| routine | `m_inout_header_vt` |
| routine | `rv_bpartner` |
| routine | `rv_c_invoice` |
| routine | `rv_t_1099extract` |

## Schema history

58 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CITY | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ADDRESS3 | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ADDRESS4 | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_location.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
