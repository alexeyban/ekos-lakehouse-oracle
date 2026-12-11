---
title: "U_WEBMENU"
order: 4
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.e15450
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# U_WEBMENU

Area [U](../../../source/data-model/u/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_U_WebMenu`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `u_webmenu_id` | numeric(10,0) | PK | yes | Web Menu |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(120) |  | yes | Name |  |  |  |
| `menulink` | character varying(510) |  | yes | Menu Link |  |  |  |
| `module` | character varying(120) |  | yes | Module |  |  |  |
| `parentmenu_id` | numeric(10,0) |  |  | Parent Menu | [U_WEBMENU](../../../source/data-model/u/u_webmenu.md) |  |  |
| `hassubmenu` | character(1) |  | yes | Has SubMenu |  |  |  |
| `description` | character varying(200) |  |  | Description |  |  |  |
| `imagelink` | character varying(510) |  |  | Image Link |  |  |  |
| `position` | character varying(10) |  |  | Position |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `category` | character varying(120) |  |  | Category |  |  |  |
| `sequence` | numeric(10,0) |  |  | Sequence |  |  |  |
| `u_webmenu_uu` | character varying(36) |  |  | U_WebMenu_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.u_webmenu.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
