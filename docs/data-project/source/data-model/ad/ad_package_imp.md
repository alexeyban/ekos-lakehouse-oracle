---
title: "AD_PACKAGE_IMP"
order: 98
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.3e5a71
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PACKAGE_IMP

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Imp`, access level 6 - System - Client.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_package_imp_id` | Package Imp | numeric(10,0) | yes |  | Package Imp. |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(500) | yes |  | Alphanumeric identifier of the entity |
| `pk_status` | Package Status | character varying(22) |  |  | Package Status |
| `releaseno` | Release No | character varying(20) |  |  | Internal Release Number |
| `pk_version` | Package Version | character varying(20) |  |  | Package Version |
| `version` | Version | character varying(20) |  |  | Version of the table definition |
| `description` | Description | character varying(1000) |  |  | Optional short description of the record |
| `email` | EMail Address | character varying(60) |  |  | Electronic Mail Address; ⚠️ may hold personal data (email) |
| `processed` | Processed | character(1) |  | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `processing` | Process Now | character(1) | yes | `Y` yes, `N` no | Process Now; default `'N'::bpchar` |
| `creator` | Creator | character varying(60) |  |  | Creator |
| `creatorcontact` | Creator Contact | character varying(255) |  |  | Creator Contact |
| `createddate` | Created Date | character varying(25) |  |  | Created Date |
| `updateddate` | Updated Date | character varying(25) |  |  | Updated Date |
| `uninstall` | Uninstall | character(1) |  | `Y` yes, `N` no | Uninstall |
| `ad_package_imp_uu` | AD_Package_Imp_UU | character varying(36) |  |  | AD_Package_Imp_UU; default `NULL::character varying` |
| `ad_package_imp_proc_id` | Package Imp. Proc | numeric(10,0) |  |  | Package Imp. Proc.; default `NULL::numeric` |

key is given for 2 of 24 rows only: `ad_package_imp_id` (PK); `ad_package_imp_proc_id` (→ [AD_PACKAGE_IMP_PROC](../../../source/data-model/ad/ad_package_imp_proc.md)).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_package_imp.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
