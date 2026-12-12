---
title: "U_WEBMENU"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.007c5e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# U_WEBMENU

Area [U](../../../source/data-model/u/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_U_WebMenu`, access level 4 - System.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `u_webmenu_id` | Web Menu | numeric(10,0) | yes | Web Menu |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `name` | Name | character varying(120) | yes | Alphanumeric identifier of the entity |
| `menulink` | Menu Link | character varying(510) | yes | Menu Link |
| `module` | Module | character varying(120) | yes | Module |
| `parentmenu_id` | Parent Menu | numeric(10,0) |  | Parent Menu |
| `hassubmenu` | Has SubMenu | character(1) | yes | Has SubMenu; default `'N'::bpchar` |
| `description` | Description | character varying(200) |  | Optional short description of the record |
| `imagelink` | Image Link | character varying(510) |  | Image Link |
| `position` | Position | character varying(10) |  | Position |
| `help` | Comment/Help | character varying(2000) |  | Comment or Hint |
| `category` | Category | character varying(120) |  | Category |
| `sequence` | Sequence | numeric(10,0) |  | Sequence |
| `u_webmenu_uu` | U_WebMenu_UU | character varying(36) |  | U_WebMenu_UU; default `NULL::character varying` |

key is given for 2 of 20 rows only: `u_webmenu_id` (PK); `parentmenu_id` (→ [U_WEBMENU](../../../source/data-model/u/u_webmenu.md)).

values is given for 2 of 20 rows only: `isactive` (`Y` yes, `N` no); `hassubmenu` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `u_webmenu.u_webmenu_hassubmenu_check` | `hassubmenu = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `u_webmenu.u_webmenu_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [U_WEBMENU](../../../source/data-model/u/u_webmenu.md) | u_webmenu.parentmenu_id → u_webmenu.u_webmenu_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [U_ROLEMENU](../../../source/data-model/u/u_rolemenu.md) | u_rolemenu.u_webmenu_id → u_webmenu.u_webmenu_id | NO ACTION |
| [U_WEBMENU](../../../source/data-model/u/u_webmenu.md) | u_webmenu.parentmenu_id → u_webmenu.u_webmenu_id | NO ACTION |

```mermaid
erDiagram
  U_WEBMENU ||--o{ U_ROLEMENU : ""
  U_WEBMENU ||--o{ U_WEBMENU : ""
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
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

35 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | U_WEBMENU_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IMAGELINK | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CATEGORY | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MODULE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | POSITION | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.u_webmenu.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
