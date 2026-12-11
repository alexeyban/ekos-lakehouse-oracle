---
title: "C_ADDRESSVALIDATION"
order: 11
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.b63af0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_ADDRESSVALIDATION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_AddressValidation`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_addressvalidation_id` | numeric(10,0) | PK | yes | Address Validation |  |  |  |
| `c_addressvalidation_uu` | character varying(36) |  |  | C_AddressValidation_UU |  |  |  |
| `c_addressvalidationcfg_id` | numeric(10,0) |  | yes | Address Validation Configuration | [C_ADDRESSVALIDATIONCFG](../../../source/data-model/c/c_addressvalidationcfg.md) |  |  |
| `connectionkey` | character varying(60) |  |  | Connection Key |  |  |  |
| `connectionpassword` | character varying(60) |  | yes | Connection Password |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `userid` | character varying(60) |  | yes | User ID |  |  |  |
| `shipperaccount` | character varying(40) |  |  | Shipper Account Number |  |  |  |
| `shippermeter` | character varying(255) |  |  | Shipper Meter |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2020-08-04T01:00 | i7.1z | `modify_column` | USERID | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | USERID | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CONNECTIONPASSWORD | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CONNECTIONKEY | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_ADDRESSVALIDATION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | USERID | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_addressvalidation.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
