---
title: "AD_COLOR"
order: 29
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c690f1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_COLOR

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Color`, access level 4 - System.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_color_id` | numeric(10,0) | PK | yes | System Color |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `colortype` | character(1) |  | yes | Color Type |  |  |  |
| `red` | numeric(10,0) |  | yes | Red |  |  |  |
| `green` | numeric(10,0) |  | yes | Green |  |  |  |
| `blue` | numeric(10,0) |  | yes | Blue |  |  |  |
| `alpha` | numeric(10,0) |  | yes | Alpha |  |  |  |
| `ad_image_id` | numeric(10,0) |  |  | Image | [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  |
| `imagealpha` | numeric |  | yes | Image Alpha |  |  |  |
| `red_1` | numeric(10,0) |  |  | 2nd Red |  |  |  |
| `green_1` | numeric(10,0) |  |  | 2nd Green |  |  |  |
| `blue_1` | numeric(10,0) |  |  | 2nd Blue |  |  |  |
| `alpha_1` | numeric(10,0) |  |  | 2nd Alpha |  |  |  |
| `linewidth` | numeric(10,0) |  |  | Line Width |  |  |  |
| `linedistance` | numeric(10,0) |  |  | Line Distance |  |  |  |
| `startpoint` | numeric(10,0) |  |  | Start Point |  |  |  |
| `repeatdistance` | numeric(10,0) |  |  | Repeat Distance |  |  |  |
| `ad_color_uu` | character varying(36) |  |  | AD_Color_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_color.ad_color_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_color.ad_image_id → ad_image.ad_image_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_COLOR_TRL](../../../source/data-model/ad/ad_color_trl.md) | ad_color_trl.ad_color_id → ad_color.ad_color_id | CASCADE |
| [AD_DESKTOP](../../../source/data-model/ad/ad_desktop.md) | ad_desktop.ad_color_id → ad_color.ad_color_id | NO ACTION |
| [AD_WINDOW](../../../source/data-model/ad/ad_window.md) | ad_window.ad_color_id → ad_color.ad_color_id | NO ACTION |
| [AD_WORKBENCH](../../../source/data-model/ad/ad_workbench.md) | ad_workbench.ad_color_id → ad_color.ad_color_id | NO ACTION |

```mermaid
erDiagram
  AD_COLOR ||--o{ AD_COLOR_TRL : ""
  AD_COLOR ||--o{ AD_DESKTOP : ""
  AD_COLOR ||--o{ AD_WINDOW : ""
  AD_COLOR ||--o{ AD_WORKBENCH : ""
  AD_IMAGE ||--o{ AD_COLOR : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

12 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_COLOR_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.ad_color.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
