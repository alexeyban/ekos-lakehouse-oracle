---
title: "AD_INFOWINDOW_ACCESS"
order: 68
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.979be3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_INFOWINDOW_ACCESS

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_InfoWindow_Access`, access level 6 - System - Client.

## Columns

10 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_infowindow_access_uu` | AD_InfoWindow_Access_UU | character varying(36) |  |  | AD_InfoWindow_Access_UU; default `NULL::character varying` |
| `ad_infowindow_id` | Info Window | numeric(10,0) | PK → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | yes | Info and search/select Window |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `ad_role_id` | Role | numeric(10,0) | PK → [AD_ROLE](../../../source/data-model/ad/ad_role.md) | yes | Responsibility Role |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |

values is given for 1 of 10 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_infowindow_access.ad_infowindow_access_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_infowindow_access.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_infowindow_access.ad_role_id → ad_role.ad_role_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_INFOWINDOW ||--o{ AD_INFOWINDOW_ACCESS : ""
  AD_ROLE ||--o{ AD_INFOWINDOW_ACCESS : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, insert, update, delete |
| routine | [role_access_update](../../../source/logic/role_access_update.md) | update |
| component | `org.adempiere.pipo.handlers` | read |

## Schema history

27 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2022-03-16T13:42 | i9 | `create_index` |  | IDEMPIERE-5221 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_INFOWINDOW_ACCESS_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2014-06-03T16:05 | i2.0z | `add_constraint` |  |  |
| 2014-06-03T16:05 | i2.0z | `add_constraint` |  |  |
| 2014-06-03T16:05 | i2.0z | `drop_constraint` |  |  |
| 2014-06-03T16:05 | i2.0z | `drop_constraint` |  |  |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_infowindow_access.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
