---
title: "AD_RECORD_ACCESS"
order: 137
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.8ae536
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_RECORD_ACCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Record_Access`, access level 6 - System - Client.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_role_id` | Role | numeric(10,0) | PK → [AD_ROLE](../../../source/data-model/ad/ad_role.md) | yes |  | Responsibility Role |
| `ad_table_id` | Table | numeric(10,0) | PK → [AD_TABLE](../../../source/data-model/ad/ad_table.md) | yes |  | Database Table information |
| `record_id` | Record ID | numeric(10,0) | PK | yes |  | Direct internal record ID |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `isreadonly` | Read Only | character(1) |  | yes | `Y` yes, `N` no | Field is read only; default `'N'::bpchar` |
| `isexclude` | Exclude | character(1) |  | yes | `Y` yes, `N` no | Exclude access to the data - if not selected Include access to the data; default `'Y'::bpchar` |
| `isdependententities` | Dependent Entities | character(1) |  | yes | `Y` yes, `N` no | Also check access in dependent entities; default `'N'::bpchar` |
| `ad_record_access_uu` | AD_Record_Access_UU | character varying(36) |  |  |  | AD_Record_Access_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_record_access.ad_record_access_isdependententities_check` | `isdependententities = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_record_access.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_record_access.ad_table_id → ad_table.ad_table_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ROLE ||--o{ AD_RECORD_ACCESS : ""
  AD_TABLE ||--o{ AD_RECORD_ACCESS : ""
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
| component | `org.adempiere.ui.zk` | read |  |  |

## Schema history

9 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_RECORD_ACCESS_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_record_access.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
