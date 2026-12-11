---
title: "AD_PACKAGE_IMP"
order: 98
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.675b28
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PACKAGE_IMP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Imp`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_package_imp_id` | numeric(10,0) | PK | yes | Package Imp |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(500) |  | yes | Name |  |  |  |
| `pk_status` | character varying(22) |  |  | Package Status |  |  |  |
| `releaseno` | character varying(20) |  |  | Release No |  |  |  |
| `pk_version` | character varying(20) |  |  | Package Version |  |  |  |
| `version` | character varying(20) |  |  | Version |  |  |  |
| `description` | character varying(1000) |  |  | Description |  |  |  |
| `email` | character varying(60) |  |  | EMail Address |  |  |  |
| `processed` | character(1) |  |  | Processed |  |  |  |
| `processing` | character(1) |  | yes | Process Now |  |  |  |
| `creator` | character varying(60) |  |  | Creator |  |  |  |
| `creatorcontact` | character varying(255) |  |  | Creator Contact |  |  |  |
| `createddate` | character varying(25) |  |  | Created Date |  |  |  |
| `updateddate` | character varying(25) |  |  | Updated Date |  |  |  |
| `uninstall` | character(1) |  |  | Uninstall |  |  |  |
| `ad_package_imp_uu` | character varying(36) |  |  | AD_Package_Imp_UU |  |  |  |
| `ad_package_imp_proc_id` | numeric(10,0) |  |  | Package Imp. Proc | [AD_PACKAGE_IMP_PROC](../../../source/data-model/ad/ad_package_imp_proc.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PACKAGE_IMP_PROC](../../../source/data-model/ad/ad_package_imp_proc.md) | ad_package_imp.ad_package_imp_proc_id → ad_package_imp_proc.ad_package_imp_proc_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PACKAGE_IMP_DETAIL](../../../source/data-model/ad/ad_package_imp_detail.md) | ad_package_imp_detail.ad_package_imp_id → ad_package_imp.ad_package_imp_id | NO ACTION |

```mermaid
erDiagram
  AD_PACKAGE_IMP ||--o{ AD_PACKAGE_IMP_DETAIL : ""
  AD_PACKAGE_IMP_PROC ||--o{ AD_PACKAGE_IMP : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.pipo` | update |  |  |
| component | `org.adempiere.plugin.utils` | read |  |  |

## Schema history

46 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-30T15:14 | iD10 | `modify_column` | Name | IDEMPIERE-5243 |
| 2022-03-30T15:14 | iD10 | `modify_column` | Name | IDEMPIERE-5243 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_9_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PK_STATUS | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PACKAGE_IMP_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CREATEDDATE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | EMAIL | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_10_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_package_imp.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
