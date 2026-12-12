---
title: "AD_COLOR"
order: 29
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9427ad
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_COLOR

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_Color`, access level 4 - System.

## Columns

26 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_color_id` | System Color | numeric(10,0) | yes |  | Color for backgrounds or indicators |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `isdefault` | Default | character(1) | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `colortype` | Color Type | character(1) | yes | `F` Normal (Flat), `G` Gradient, `L` Line, [1 more](#codes) | Color presentation for this color |
| `red` | Red | numeric(10,0) | yes |  | RGB value |
| `green` | Green | numeric(10,0) | yes |  | RGB value |
| `blue` | Blue | numeric(10,0) | yes |  | Color RGB blue value |
| `alpha` | Alpha | numeric(10,0) | yes |  | Color Alpha value 0-255 |
| `ad_image_id` | Image | numeric(10,0) |  |  | Image or Icon |
| `imagealpha` | Image Alpha | numeric | yes |  | Image Texture Composite Alpha |
| `red_1` | 2nd Red | numeric(10,0) |  |  | RGB value for second color |
| `green_1` | 2nd Green | numeric(10,0) |  |  | RGB value for second color |
| `blue_1` | 2nd Blue | numeric(10,0) |  |  | RGB value for second color |
| `alpha_1` | 2nd Alpha | numeric(10,0) |  |  | Alpha value for second color |
| `linewidth` | Line Width | numeric(10,0) |  |  | Width of the lines |
| `linedistance` | Line Distance | numeric(10,0) |  |  | Distance between lines |
| `startpoint` | Start Point | numeric(10,0) |  | `1` North, `2` North East, `3` East, [5 more](#codes) | Start point of the gradient colors |
| `repeatdistance` | Repeat Distance | numeric(10,0) |  |  | Distance in points to repeat gradient color - or zero |
| `ad_color_uu` | AD_Color_UU | character varying(36) |  |  | AD_Color_UU; default `NULL::character varying` |

key is given for 2 of 26 rows only: `ad_color_id` (PK); `ad_image_id` (→ [AD_IMAGE](../../../source/data-model/ad/ad_image.md)).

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `COLORTYPE` | `F` | Normal (Flat) |
| `COLORTYPE` | `G` | Gradient |
| `COLORTYPE` | `L` | Line |
| `COLORTYPE` | `T` | Texture (Picture) |
| `STARTPOINT` | `1` | North |
| `STARTPOINT` | `2` | North East |
| `STARTPOINT` | `3` | East |
| `STARTPOINT` | `4` | South East |
| `STARTPOINT` | `5` | South |
| `STARTPOINT` | `6` | South West |
| `STARTPOINT` | `7` | West |
| `STARTPOINT` | `8` | North West |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_color.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
