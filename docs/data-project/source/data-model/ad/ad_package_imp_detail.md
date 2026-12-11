---
title: "AD_PACKAGE_IMP_DETAIL"
order: 100
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.69c742
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PACKAGE_IMP_DETAIL

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Package_Imp_Detail`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_package_imp_detail_id` | numeric(10,0) | PK | yes | Imp. Package Detail |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(2000) |  |  | Name |  |  |  |
| `ad_package_imp_id` | numeric(10,0) |  | yes | Package Imp | [AD_PACKAGE_IMP](../../../source/data-model/ad/ad_package_imp.md) |  |  |
| `record_id` | numeric(10,0) |  | yes | Record ID |  |  |  |
| `ad_backup_id` | numeric(10,0) |  |  | Backup |  |  |  |
| `action` | character varying(20) |  |  | Action |  |  |  |
| `success` | character varying(20) |  |  | Success |  |  |  |
| `type` | character varying(60) |  |  | Type |  |  |  |
| `tablename` | character varying(60) |  |  | DB Table Name |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `uninstall` | character(1) |  |  | Uninstall |  |  |  |
| `ad_package_imp_detail_uu` | character varying(36) |  |  | AD_Package_Imp_Detail_UU |  |  |  |
| `execcode` | text |  |  | Execution Code |  |  |  |
| `result` | text |  |  | Result |  |  |  |
| `record_uu` | character varying(36) |  |  | Record UUID |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_PACKAGE_IMP](../../../source/data-model/ad/ad_package_imp.md) | ad_package_imp_detail.ad_package_imp_id → ad_package_imp.ad_package_imp_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_package_imp_detail.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_PACKAGE_IMP ||--o{ AD_PACKAGE_IMP_DETAIL : ""
  AD_TABLE ||--o{ AD_PACKAGE_IMP_DETAIL : ""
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
| component | `org.adempiere.pipo` | read |  |  |

## Schema history

34 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-11-26T16:58 | iD11 | `add_column` | Record_UU |  |
| 2023-11-26T16:58 | iD11 | `add_column` | Record_UU |  |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-09-17T18:08 | i8.2 | `add_column` | ExecCode | IDEMPIERE-4968 |
| 2021-09-17T18:08 | i8.2 | `add_column` | Result | IDEMPIERE-4968 |
| 2021-09-17T18:08 | i8.2 | `add_column` | ExecCode | IDEMPIERE-4968 |
| 2021-09-17T18:08 | i8.2 | `add_column` | Result | IDEMPIERE-4968 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | TYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ACTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_package_imp_detail.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
