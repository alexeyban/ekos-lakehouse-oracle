---
title: "AD_TAB_CUSTOMIZATION"
order: 187
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.0816d1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_TAB_CUSTOMIZATION

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Tab_Customization`, access level 4 - System.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `ad_tab_customization_id` | Tab Customization | numeric(10,0) | PK | yes |  | Tab Customization; default `NULL::numeric` |
| `ad_tab_id` | Tab | numeric(10,0) | → [AD_TAB](../../../source/data-model/ad/ad_tab.md) |  |  | Tab within a Window; default `NULL::numeric` |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) | yes |  | User within the system - Internal or Business Partner Contact |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `custom` | Custom | character varying(2000) |  | yes |  | Custom |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_tab_customization_uu` | AD_Tab_Customization_UU | character varying(36) |  |  |  | AD_Tab_Customization_UU; default `NULL::character varying` |
| `isdisplayedgrid` | Show in Grid | character(1) |  |  | `N` No, `Y` Yes | Show in Grid; default `NULL::bpchar` |
| `isquickform` | Quick Form | character(1) |  |  | `Y` yes, `N` no | Display in Quick Form; default `'N'::bpchar` |
| `isautohideemptycolumn` | Auto Hide Empty Column | character(1) |  |  | `N` No, `Y` Yes | Auto Hide Empty Column; default `NULL::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `ad_tab_customization.ad_tab_customization_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_tab_customization.ad_tab_customization_isquickform_check` | `isquickform = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_TAB](../../../source/data-model/ad/ad_tab.md) | ad_tab_customization.ad_tab_id → ad_tab.ad_tab_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | ad_tab_customization.ad_user_id → ad_user.ad_user_id | CASCADE |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_TAB ||--o{ AD_TAB_CUSTOMIZATION : ""
  AD_USER ||--o{ AD_TAB_CUSTOMIZATION : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ISAUTOHIDEEMPTYCOLUMN` | `N` | No |
| `ISAUTOHIDEEMPTYCOLUMN` | `Y` | Yes |
| `ISDISPLAYEDGRID` | `N` | No |
| `ISDISPLAYEDGRID` | `Y` | Yes |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 3 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

32 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-06-17T16:41 | i8.2z | `add_column` | IsAutoHideEmptyColumn | IDEMPIERE-4835 |
| 2021-06-17T16:41 | i8.2z | `add_column` | IsAutoHideEmptyColumn | IDEMPIERE-4835 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CUSTOM | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_TAB_CUSTOMIZATION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CUSTOM | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CUSTOM | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-02-26T16:03 | i7.1z | `add_column` | IsQuickForm | IDEMPIERE-4157 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_tab_customization.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
