---
title: "AD_USERDEF_WIN"
order: 223
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e207ef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_USERDEF_WIN

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_UserDef_Win`, access level 6 - System - Client.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_userdef_win_id` | User defined Window | numeric(10,0) | PK | yes |  | User defined Window |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_role_id` | Role | numeric(10,0) | → [AD_ROLE](../../../source/data-model/ad/ad_role.md) |  |  | Responsibility Role |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `ad_window_id` | Window | numeric(10,0) | → [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | yes |  | Data entry or display window |
| `name` | Name | character varying(60) |  |  |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `ad_language` | Language | character varying(6) | → [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) |  |  | Language for this entity |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `isreadonly` | Read Only | character(1) |  | yes | `Y` yes, `N` no | Field is read only; default `'N'::bpchar` |
| `isuserupdateable` | User updatable | character(1) |  | yes | `Y` yes, `N` no | The field can be updated by the user; default `'Y'::bpchar` |
| `ad_userdef_win_uu` | AD_UserDef_Win_UU | character varying(36) |  |  |  | AD_UserDef_Win_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_userdef_win.ad_userdef_win_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_win.ad_userdef_win_isdefault_check` | `isdefault = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_win.ad_userdef_win_isreadonly_check` | `isreadonly = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_userdef_win.ad_userdef_win_isuserupdateable_check` | `isuserupdateable = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_userdef_win.ad_language → ad_language.ad_language | NO ACTION |
| [AD_ROLE](../../../source/data-model/ad/ad_role.md) | ad_userdef_win.ad_role_id → ad_role.ad_role_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_userdef_win.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_userdef_win.ad_window_id → ad_window.ad_window_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_USERDEF_TAB](../../../source/data-model/ad/ad_userdef_tab.md) | ad_userdef_tab.ad_userdef_win_id → ad_userdef_win.ad_userdef_win_id | NO ACTION |

```mermaid
erDiagram
  AD_LANGUAGE ||--o{ AD_USERDEF_WIN : ""
  AD_ROLE ||--o{ AD_USERDEF_WIN : ""
  AD_USER ||--o{ AD_USERDEF_WIN : ""
  AD_USERDEF_WIN ||--o{ AD_USERDEF_TAB : ""
  AD_WINDOW ||--o{ AD_USERDEF_WIN : ""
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

## Schema history

25 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-06-02T10:00 | i8.2 | `create_index` |  | IDEMPIERE-4813 |
| 2021-06-02T10:00 | i8.2 | `create_index` |  | IDEMPIERE-4813 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_userdef_win.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
