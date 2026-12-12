---
title: "C_ADDRESSVALIDATION"
order: 11
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2df3d1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_ADDRESSVALIDATION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AddressValidation`, access level 3 - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `c_addressvalidation_id` | Address Validation | numeric(10,0) | PK | yes | Address Validation; ⚠️ may hold personal data (postal address) |
| `c_addressvalidation_uu` | C_AddressValidation_UU | character varying(36) |  |  | C_AddressValidation_UU; ⚠️ may hold personal data (postal address); default `NULL::character varying` |
| `c_addressvalidationcfg_id` | Address Validation Configuration | numeric(10,0) | → [C_ADDRESSVALIDATIONCFG](../../../source/data-model/c/c_addressvalidationcfg.md) | yes | Address Validation Configuration; ⚠️ may hold personal data (postal address) |
| `connectionkey` | Connection Key | character varying(60) |  |  | Connection Key; default `NULL::character varying` |
| `connectionpassword` | Connection Password | character varying(60) |  | yes | Connection Password; ⚠️ may hold personal data (credential) |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `userid` | User ID | character varying(60) |  | yes | User ID or account number |
| `shipperaccount` | Shipper Account Number | character varying(40) |  |  | Shipper Account Number; default `NULL::character varying` |
| `shippermeter` | Shipper Meter | character varying(255) |  |  | Shipper Meter; default `NULL::character varying` |
| `seqno` | Sequence | numeric(10,0) |  | yes | Method of ordering records; lowest number comes first |

values is given for 1 of 17 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_addressvalidation.c_addressvalidation_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | c_addressvalidation.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_addressvalidation.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_addressvalidation.createdby → ad_user.ad_user_id | NO ACTION |
| [C_ADDRESSVALIDATIONCFG](../../../source/data-model/c/c_addressvalidationcfg.md) | c_addressvalidation.C_AddressValidationCfg_ID → c_addressvalidationcfg.c_addressvalidationcfg_id |  |
| [C_ADDRESSVALIDATIONCFG](../../../source/data-model/c/c_addressvalidationcfg.md) | c_addressvalidation.c_addressvalidationcfg_id → c_addressvalidationcfg.c_addressvalidationcfg_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ADDRESSTRANSACTION](../../../source/data-model/c/c_addresstransaction.md) | c_addresstransaction.c_addressvalidation_id → c_addressvalidation.c_addressvalidation_id | NO ACTION |
| [C_ADDRESSTRANSACTION](../../../source/data-model/c/c_addresstransaction.md) | c_addresstransaction.C_AddressValidation_ID → c_addressvalidation.c_addressvalidation_id |  |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | c_location.c_addressvalidation_id → c_addressvalidation.c_addressvalidation_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ C_ADDRESSVALIDATION : ""
  AD_ORG ||--o{ C_ADDRESSVALIDATION : ""
  AD_USER ||--o{ C_ADDRESSVALIDATION : ""
  C_ADDRESSVALIDATION ||--o{ C_ADDRESSTRANSACTION : ""
  C_ADDRESSVALIDATION ||--o{ C_LOCATION : ""
  C_ADDRESSVALIDATIONCFG ||--o{ C_ADDRESSVALIDATION : ""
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

## Schema history

73 change(s); the latest:

release: i7.1z (all 15 rows).

tickets: IDEMPIERE-3862 (all 15 rows).

| applied | operation | column |
|---|---|---|
| 2020-08-04T01:00 | `modify_column` | USERID |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `drop_column` | tmp_col_2_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_5_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_7_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_5_tmp |
| 2020-08-04T01:00 | `add_column` | tmp_col_3_tmp |
| 2020-08-04T01:00 | `modify_column` | USERID |
| 2020-08-04T01:00 | `modify_column` | NAME |
| 2020-08-04T01:00 | `modify_column` | CONNECTIONPASSWORD |
| 2020-08-04T01:00 | `modify_column` | CONNECTIONKEY |
| 2020-08-04T01:00 | `drop_column` | tmp_col_7_tmp |
| 2020-08-04T01:00 | `drop_column` | tmp_col_6_tmp |
| 2020-08-04T01:00 | `modify_column` | C_ADDRESSVALIDATION_UU |
| 2020-08-04T01:00 | `modify_column` | USERID |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_addressvalidation.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
