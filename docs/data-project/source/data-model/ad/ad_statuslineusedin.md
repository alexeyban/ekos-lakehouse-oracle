---
title: "AD_STATUSLINEUSEDIN"
order: 171
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.882f95
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_STATUSLINEUSEDIN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_StatusLineUsedIn`, access level 4 - System.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_statuslineusedin_id` | AD_StatusLineUsedIn | numeric(10,0) | PK | yes |  | AD_StatusLineUsedIn |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `ad_statuslineusedin_uu` | AD_StatusLineUsedIn_UU | character varying(36) |  |  |  | AD_StatusLineUsedIn_UU; default `NULL::character varying` |
| `ad_statusline_id` | Status Line | numeric(10,0) | → [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | yes |  | Status Line |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created |
| `createdby` | Created By | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  | Data entry or display window; default `NULL::numeric` |
| `ad_tab_id` | Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  | Tab within a Window; default `NULL::numeric` |
| `isstatusline` | Status Line | character(1) |  | yes | `Y` yes, `N` no | Defines if this record refers to a status line or to a help widget; default `'Y'::bpchar` |
| `seqno` | Sequence | numeric(10,0) |  |  |  | Method of ordering records; lowest number comes first; default `NULL::numeric` |
| `ad_table_id` | Table | numeric(10,0) | → [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  | Database Table information; default `NULL::numeric` |
| `entitytype` | Entity Type | character varying(40) | → [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) |  |  | Dictionary Entity Type; Determines ownership and synchronization; default `'U'::character varying` |
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  | Info and search/select Window; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `ad_statuslineusedin.ad_statuslineusedin_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_statuslineusedin.ad_statuslineusedin_isstatusline_check` | `isstatusline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_statuslineusedin.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_statuslineusedin.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_statuslineusedin.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | ad_statuslineusedin.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | ad_statuslineusedin.AD_StatusLine_ID → ad_statusline.ad_statusline_id |  |
| [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) | ad_statuslineusedin.ad_statusline_id → ad_statusline.ad_statusline_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_statuslineusedin.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_TABLE](../../../source/data-model/ad/ad_table.md) | ad_statuslineusedin.ad_table_id → ad_table.ad_table_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_statuslineusedin.createdby → ad_user.ad_user_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_statuslineusedin.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_ENTITYTYPE ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_INFOWINDOW ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_ORG ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_STATUSLINE ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_TAB ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_TABLE ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_USER ||--o{ AD_STATUSLINEUSEDIN : ""
  AD_WINDOW ||--o{ AD_STATUSLINEUSEDIN : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

57 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-06-19T09:14 | iD11 | `add_column` | AD_InfoWindow_ID | IDEMPIERE-5772 |
| 2023-06-19T09:14 | iD11 | `add_constraint` |  | IDEMPIERE-5772 |
| 2023-06-19T09:14 | iD11 | `add_column` | AD_InfoWindow_ID | IDEMPIERE-5772 |
| 2023-06-19T09:14 | iD11 | `add_constraint` |  | IDEMPIERE-5772 |
| 2020-09-16T16:00 | i7.1z | `add_constraint` |  | IDEMPIERE-3336 |
| 2020-09-16T16:00 | i7.1z | `add_constraint` |  | IDEMPIERE-3336 |
| 2020-09-16T16:00 | i7.1z | `add_column` | EntityType | IDEMPIERE-3336 |
| 2020-09-16T16:00 | i7.1z | `add_column` | EntityType | IDEMPIERE-3336 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_STATUSLINEUSEDIN_UU | IDEMPIERE-3862 |
| 2014-01-12T15:25 | i2.0z | `add_constraint` |  | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_constraint` |  | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_column` | IsStatusLine | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `create_table` |  | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_constraint` |  | IDEMPIERE-1150 |
| 2014-01-12T15:25 | i2.0z | `add_constraint` |  | IDEMPIERE-1150 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.EntityType.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_statuslineusedin.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
