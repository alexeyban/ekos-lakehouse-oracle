---
title: "AD_USERDEF_INFO"
order: 215
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.687ac7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERDEF_INFO

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Info`, access level 6 - System - Client.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_userdef_info_id` | User defined Info Window | numeric(10,0) | PK | yes | User defined Info Window |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  | Responsibility Role; default `NULL::numeric` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact; default `NULL::numeric` |
| `ad_infowindow_id` | Info Window | numeric(10,0) | → [AD_INFOWINDOW](../../../source/data-model/ad/ad_infowindow.md) | yes | Info and search/select Window |
| `name` | Name | character varying(60) |  |  | Alphanumeric identifier of the entity; default `NULL::character varying` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  | Comment or Hint; default `NULL::character varying` |
| `ad_language` | Language | character varying(6) | → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) |  | Language for this entity; default `NULL::character varying` |
| `ad_userdef_info_uu` | AD_UserDef_Info_UU | character varying(36) |  |  | AD_UserDef_Info_UU; default `NULL::character varying` |
| `isshowindashboard` | Show in Dashboard | character(1) |  |  | Show the dashlet in the dashboard; default `NULL::bpchar` |
| `seqno` | Sequence | numeric(10,0) |  | yes | Method of ordering records; lowest number comes first; default `'0'::numeric` |
| `imageurl` | Image URL | character varying(120) |  |  | URL of  image; default `NULL::character varying` |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) |  | Data entry or display window; default `NULL::numeric` |
| `po_window_id` | PO Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) (code) |  | Purchase Order Window; default `NULL::numeric` |

values is given for 2 of 21 rows only: `isactive` (`Y` yes, `N` no); `isshowindashboard` (`N` No, `Y` Yes).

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ISSHOWINDASHBOARD` | `N` | No |
| `ISSHOWINDASHBOARD` | `Y` | Yes |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userdef_info.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
