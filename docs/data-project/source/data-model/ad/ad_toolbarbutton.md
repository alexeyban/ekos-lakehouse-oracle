---
title: "AD_TOOLBARBUTTON"
order: 193
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.14d0bb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_TOOLBARBUTTON

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_ToolBarButton`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `actionclassname` | character varying(255) |  |  | Service Component Name |  |  |  |
| `actionname` | character varying(60) |  |  | Action Name |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `ad_toolbarbutton_id` | numeric(10,0) | PK | yes | ToolBar Button |  |  |  |
| `classname` | character varying(255) |  |  |  |  |  |  |
| `componentname` | character varying(255) |  | yes | Component Name |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `iscustomization` | character(1) |  | yes | Customization |  |  |  |
| `keystroke_keycode` | numeric(10,0) |  |  | Key Code |  |  |  |
| `keystroke_modifiers` | numeric(10,0) |  |  | Keystroke Modifiers |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_toolbarbutton_uu` | character varying(36) |  |  | AD_ToolBarButton_UU |  |  |  |
| `action` | character(1) |  | yes | Action |  |  |  |
| `ad_tab_id` | numeric(10,0) |  |  | Tab | [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  |
| `ad_process_id` | numeric(10,0) |  |  | Process | [AD_PROCESS](../../../source/data-model/ad/ad_process.md) |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `seqno` | numeric(10,0) |  |  | Sequence |  |  |  |
| `isadvancedbutton` | character(1) |  | yes | Advanced Button |  |  |  |
| `isaddseparator` | character(1) |  | yes | Add Separator |  |  |  |
| `entitytype` | character varying(40) |  | yes | Entity Type |  |  |  |
| `isshowmore` | character(1) |  |  | Group in show more |  |  |  |
| `readonlylogic` | character varying(2000) |  |  | Read Only Logic |  |  |  |
| `pressedlogic` | character varying(2000) |  |  | Pressed Logic |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_toolbarbutton.ad_toolbarbutton_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_toolbarbutton.ad_toolbarbutton_isaddseparator_check` | `isaddseparator = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_toolbarbutton.ad_toolbarbutton_isadvancedbutton_check` | `isadvancedbutton = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_toolbarbutton.ad_toolbarbutton_iscustomization_check` | `iscustomization = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_toolbarbutton.ad_toolbarbutton_isshowmore_check` | `isshowmore = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ENTITYTYPE](../../../source/data-model/ad/ad_entitytype.md) | ad_toolbarbutton.entitytype → ad_entitytype.entitytype | NO ACTION |
| [AD_PROCESS](../../../source/data-model/ad/ad_process.md) | ad_toolbarbutton.ad_process_id → ad_process.ad_process_id | NO ACTION |
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_toolbarbutton.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_TOOLBARBUTTONRESTRICT](../../../source/data-model/ad/ad_toolbarbuttonrestrict.md) | ad_toolbarbuttonrestrict.ad_toolbarbutton_id → ad_toolbarbutton.ad_toolbarbutton_id | NO ACTION |

```mermaid
erDiagram
  AD_ENTITYTYPE ||--o{ AD_TOOLBARBUTTON : ""
  AD_PROCESS ||--o{ AD_TOOLBARBUTTON : ""
  AD_TAB ||--o{ AD_TOOLBARBUTTON : ""
  AD_TOOLBARBUTTON ||--o{ AD_TOOLBARBUTTONRESTRICT : ""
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

58 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-09T10:00 | iD10 | `add_column` | ReadOnlyLogic | IDEMPIERE-3334 |
| 2022-11-09T10:00 | iD10 | `add_column` | ReadOnlyLogic | IDEMPIERE-3334 |
| 2022-11-09T10:00 | iD10 | `add_column` | PressedLogic | IDEMPIERE-3334 |
| 2022-11-09T10:00 | iD10 | `add_column` | PressedLogic | IDEMPIERE-3334 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_TOOLBARBUTTON_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ACTIONCLASSNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_toolbarbutton.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
