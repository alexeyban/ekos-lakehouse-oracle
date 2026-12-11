---
title: "AD_USERDEF_INFO"
order: 215
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.baec16
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_USERDEF_INFO

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Info`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_userdef_info_id` | numeric(10,0) | PK | yes | User defined Info Window |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_role_id` | numeric(10,0) |  |  | Role | [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `ad_infowindow_id` | numeric(10,0) |  | yes | Info Window | [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) |  |  |
| `name` | character varying(60) |  |  | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `ad_language` | character varying(6) |  |  | Language |  |  |  |
| `ad_userdef_info_uu` | character varying(36) |  |  | AD_UserDef_Info_UU |  |  |  |
| `isshowindashboard` | character(1) |  |  | Show in Dashboard |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `imageurl` | character varying(120) |  |  | Image URL |  |  |  |
| `ad_window_id` | numeric(10,0) |  |  | Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |
| `po_window_id` | numeric(10,0) |  |  | PO Window | [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_userdef_info.ad_userdef_info_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_info.ad_userdef_info_isshowindashboard_check` | `isshowindashboard = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | ad_userdef_info.ad_infowindow_id → ad_infowindow.ad_infowindow_id | CASCADE |
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_userdef_info.ad_language → ad_language.ad_language | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_userdef_info.ad_role_id → ad_role.ad_role_id | CASCADE |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_userdef_info.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_userdef_info.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_USERDEF_INFO_COLUMN](../../../source/data-model/ad/ad_userdef_info_column.md) | ad_userdef_info_column.ad_userdef_info_id → ad_userdef_info.ad_userdef_info_id | NO ACTION |
| [AD_USERDEF_INFO_COLUMN](../../../source/data-model/ad/ad_userdef_info_column.md) | ad_userdef_info_column.AD_UserDef_Info_ID → ad_userdef_info.ad_userdef_info_id |  |
| [AD_USERDEF_INFO_RELATED](../../../source/data-model/ad/ad_userdef_info_related.md) | ad_userdef_info_related.ad_userdef_info_id → ad_userdef_info.ad_userdef_info_id | NO ACTION |
| [AD_USERDEF_INFO_RELATED](../../../source/data-model/ad/ad_userdef_info_related.md) | ad_userdef_info_related.AD_UserDef_Info_ID → ad_userdef_info.ad_userdef_info_id |  |

```mermaid
erDiagram
  AD_INFOWINDOW ||--o{ AD_USERDEF_INFO : ""
  AD_LANGUAGE ||--o{ AD_USERDEF_INFO : ""
  AD_ROLE ||--o{ AD_USERDEF_INFO : ""
  AD_USER ||--o{ AD_USERDEF_INFO : ""
  AD_USERDEF_INFO ||--o{ AD_USERDEF_INFO_COLUMN : ""
  AD_USERDEF_INFO ||--o{ AD_USERDEF_INFO_RELATED : ""
  AD_WINDOW ||--o{ AD_USERDEF_INFO : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

58 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2022-01-03T11:30 | i9 | `add_constraint` |  | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_column` | AD_Window_ID | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_column` | PO_Window_ID | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_constraint` |  | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_constraint` |  | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_column` | PO_Window_ID | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_constraint` |  | IDEMPIERE-3561 |
| 2022-01-03T11:30 | i9 | `add_column` | AD_Window_ID | IDEMPIERE-3561 |
| 2021-09-06T15:00 | i8.2z | `add_column` | ImageURL | IDEMPIERE-4946 |
| 2021-09-06T15:00 | i8.2z | `add_column` | IsShowInDashboard | IDEMPIERE-4946 |
| 2021-09-06T15:00 | i8.2z | `add_column` | ImageURL | IDEMPIERE-4946 |
| 2021-09-06T15:00 | i8.2z | `add_column` | SeqNo | IDEMPIERE-4946 |
| 2021-09-06T15:00 | i8.2z | `add_column` | SeqNo | IDEMPIERE-4946 |
| 2021-09-06T15:00 | i8.2z | `add_column` | IsShowInDashboard | IDEMPIERE-4946 |
| 2021-06-02T10:00 | i8.2 | `create_index` |  | IDEMPIERE-4813 |

## Notes

<!-- ekos:manual id="table.ad_userdef_info.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
