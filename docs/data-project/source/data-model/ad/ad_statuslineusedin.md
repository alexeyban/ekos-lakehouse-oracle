---
title: "AD_STATUSLINEUSEDIN"
order: 171
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.4f36b5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_STATUSLINEUSEDIN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_StatusLineUsedIn`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_statuslineusedin_id` | numeric(10,0) | PK | yes | AD_StatusLineUsedIn |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_statuslineusedin_uu` | character varying(36) |  |  | AD_StatusLineUsedIn_UU |  |  |  |
| `ad_statusline_id` | numeric(10,0) |  | yes | Status Line | [AD_STATUSLINE](../../../source/data-model/ad/ad_statusline.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `ad_tab_id` | numeric(10,0) |  |  | Tab | [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  |
| `isstatusline` | character(1) |  | yes | Status Line |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `ad_table_id` | numeric(10,0) |  |  | Table | [AD_TABLE](../../../source/data-model/ad/ad_table.md) |  |  |
| `entitytype` | character varying(40) |  |  | Entity Type |  |  |  |
| `ad_infowindow_id` | numeric(10,0) |  |  | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.ad_statuslineusedin.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
