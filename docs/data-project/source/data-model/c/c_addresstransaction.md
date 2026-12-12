---
title: "C_ADDRESSTRANSACTION"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.7e2497
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ADDRESSTRANSACTION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AddressTransaction`, access level 3 - Client - Org.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `address1` | Address 1 | character varying(60) |  |  |  | Address line 1 for this location; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `address2` | Address 2 | character varying(60) |  |  |  | Address line 2 for this location; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `address3` | Address 3 | character varying(60) |  |  |  | Address Line 3 for the location; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `address4` | Address 4 | character varying(60) |  |  |  | Address Line 4 for the location; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `c_addresstransaction_id` | Address Transaction | numeric(10,0) | PK | yes |  | Address Transaction; ⚠️ may hold personal data (postal address) |
| `c_addresstransaction_uu` | C_AddressTransaction_UU | character varying(36) |  |  |  | C_AddressTransaction_UU; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `c_addressvalidation_id` | Address Validation | numeric(10,0) | → [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | yes |  | Address Validation; ⚠️ may hold personal data (postal address) |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) |  |  | Location or Address; default `NULL::numeric` |
| `city` | City | character varying(60) |  |  |  | Identifies a City; default `NULL::character varying` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `isvalid` | Valid | character(1) |  | yes | `Y` yes, `N` no | Element is valid; default `'N'::bpchar` |
| `postal` | ZIP | character varying(10) |  |  |  | Postal code; default `NULL::character varying` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `region` | Region | character varying(60) |  |  |  | Region; default `NULL::character varying` |
| `result` | Result | character varying(2000) |  |  |  | Result of the action taken; default `NULL::character varying` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `country` | Country | character varying(60) |  |  |  | Country; default `NULL::character varying` |
| `comments` | Comments | character varying(2000) |  |  |  | Comments or additional information; default `NULL::character varying` |
| `address5` | Address 5 | character varying(60) |  |  |  | Address Line 5 for the location; ⚠️ may hold personal data (postal address); default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_addresstransaction.c_addresstransaction_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_addresstransaction.c_addresstransaction_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_addresstransaction.c_addresstransaction_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_addresstransaction.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_addresstransaction.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_addresstransaction.createdby → ad_user.ad_user_id | NO ACTION |
| [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | c_addresstransaction.c_addressvalidation_id → c_addressvalidation.c_addressvalidation_id | NO ACTION |
| [C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) | c_addresstransaction.C_AddressValidation_ID → c_addressvalidation.c_addressvalidation_id |  |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | c_addresstransaction.c_location_id → c_location.c_location_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_ADDRESSTRANSACTION : ""
  AD_ORG ||--o{ C_ADDRESSTRANSACTION : ""
  AD_USER ||--o{ C_ADDRESSTRANSACTION : ""
  C_ADDRESSVALIDATION ||--o{ C_ADDRESSTRANSACTION : ""
  C_LOCATION ||--o{ C_ADDRESSTRANSACTION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

96 change(s); the latest:

release: i7.1z (all 15 rows).

tickets: IDEMPIERE-3862 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2020-08-04T01:00 | `add_column` | tmp_col_6_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_1_tmp |
| 2020-08-04T01:00 | `modify_column` | CITY |
| 2020-08-04T01:00 | `drop_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `modify_column` | COUNTRY |
| 2020-08-04T01:00 | `drop_column` | tmp_col_6_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_4_tmp |
| 2020-08-04T01:00 | `modify_column` | ADDRESS3 |
| 2020-08-04T01:00 | `add_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `modify_column` | ADDRESS1 |
| 2020-08-04T01:00 | `drop_column` | tmp_col_10_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_7_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_8_tmp |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_addresstransaction.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
