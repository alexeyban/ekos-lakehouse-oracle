---
title: "AD_PACKAGE_EXP"
order: 95
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.563c29
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PACKAGE_EXP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Exp`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_package_exp_id` | numeric(10,0) | PK | yes | Package Exp |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_package_type` | character varying(1) |  |  | Package Type |  |  |  |
| `email` | character varying(30) |  |  | EMail Address |  |  |  |
| `instructions` | character varying(1000) |  |  | Instructions |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |
| `releaseno` | character varying(20) |  |  | Release No |  |  |  |
| `version` | character varying(20) |  |  | Version |  |  |  |
| `username` | character varying(30) |  |  | User Name |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `pk_version` | character varying(20) |  | yes | Package Version |  |  |  |
| `file_directory` | character varying(255) |  |  | File_Directory |  |  |  |
| `description` | character varying(1000) |  |  | Description |  |  |  |
| `ad_package_exp_uu` | character varying(36) |  |  | AD_Package_Exp_UU |  |  |  |
| `datefrom` | timestamp without time zone |  |  | Date From |  |  |  |
| `isexportdictionaryentity` | character(1) |  | yes | Export Dictionary Entity |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_package_exp.ad_package_exp_isexportdictionaryentity_check` | `isexportdictionaryentity = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PACKAGE_EXP_DETAIL](../../../source/data-model/ad/ad_package_exp_detail.md) | ad_package_exp_detail.ad_package_exp_id → ad_package_exp.ad_package_exp_id | NO ACTION |

```mermaid
erDiagram
  AD_PACKAGE_EXP ||--o{ AD_PACKAGE_EXP_DETAIL : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

43 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-10-27T15:12 | iD12 | `add_column` | IsIncludeOrganizationId | IDEMPIERE-6706 |
| 2025-10-27T15:12 | iD12 | `add_column` | IsIncludeOrganizationId | IDEMPIERE-6706 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PACKAGE_EXP_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PK_VERSION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_11_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_11_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PK_VERSION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | RELEASENO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.IsIncludeOrganizationId` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_package_exp.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
