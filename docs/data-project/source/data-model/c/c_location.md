---
title: "C_LOCATION"
order: 107
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.6da7b3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_LOCATION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_Location`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_location_id` | numeric(10,0) | PK | yes | Address |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `address1` | character varying(60) |  |  | Address 1 |  |  |  |
| `address2` | character varying(60) |  |  | Address 2 |  |  |  |
| `city` | character varying(60) |  |  | City |  |  |  |
| `postal` | character varying(10) |  |  | ZIP |  |  |  |
| `postal_add` | character varying(10) |  |  | Additional Zip |  |  |  |
| `c_country_id` | numeric(10,0) |  | yes | Country | [C_COUNTRY](../../../source/data-model/c/c_country.md) |  |  |
| `c_region_id` | numeric(10,0) |  |  | Region | [C_REGION](../../../source/data-model/c/c_region.md) |  |  |
| `c_city_id` | numeric(10,0) |  |  | City | [C_CITY](../../../source/data-model/c/c_city.md) |  |  |
| `regionname` | character varying(40) |  |  | Region |  |  |  |
| `address3` | character varying(60) |  |  | Address 3 |  |  |  |
| `address4` | character varying(60) |  |  | Address 4 |  |  |  |
| `c_location_uu` | character varying(36) |  |  | C_Location_UU |  |  |  |
| `validateaddress` | character(1) |  |  | Validate Address |  |  |  |
| `result` | character varying(2000) |  |  | Result |  |  |  |
| `isvalid` | character(1) |  |  | Valid |  |  |  |
| `c_addressvalidation_id` | numeric(10,0) |  |  | Address Validation | [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) |  |  |
| `address5` | character varying(60) |  |  | Address 5 |  |  |  |
| `comments` | character varying(2000) |  |  | Comments |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_location.c_location_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_location.c_location_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_location.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_location.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | c_location.c_addressvalidation_id → c_addressvalidation.c_addressvalidation_id | NO ACTION |
| [C_CITY](../../../source/data-model/c/c_city.md) | c_location.c_city_id → c_city.c_city_id | NO ACTION |
| [C_COUNTRY](../../../source/data-model/c/c_country.md) | c_location.c_country_id → c_country.c_country_id | NO ACTION |
| [C_REGION](../../../source/data-model/c/c_region.md) | c_location.c_region_id → c_region.c_region_id | NO ACTION |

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `C_ORDER_HEADER_V` | read |  |  |
| routine | `C_ORDER_HEADER_VT` | read |  |  |
| routine | `M_INOUT_HEADER_V` | read |  |  |
| routine | `M_INOUT_HEADER_VT` | read |  |  |
| routine | `c_dunning_header_v` | read |  |  |
| routine | `c_dunning_header_vt` | read |  |  |
| routine | `c_invoice_header_v` | read |  |  |
| routine | `c_invoice_header_vt` | read |  |  |
| routine | `c_order_header_v` | read |  |  |
| routine | `c_order_header_vt` | read |  |  |
| routine | `dd_order_header_v` | read |  |  |
| routine | `dd_order_header_vt` | read |  |  |
| routine | `m_inout_header_v` | read |  |  |
| routine | `m_inout_header_vt` | read |  |  |
| routine | `rv_bpartner` | read |  |  |
| routine | `rv_c_invoice` | read |  |  |
| routine | `rv_t_1099extract` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_location.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
