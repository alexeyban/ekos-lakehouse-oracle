---
title: "AD_PRINTPAPER"
order: 125
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.13a89d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PRINTPAPER

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintPaper`, access level 6 - System - Client.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `ad_printpaper_id` | Print Paper | numeric(10,0) | yes |  | Printer paper definition |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `isdefault` | Default | character(1) | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `islandscape` | Landscape | character(1) | yes | `Y` yes, `N` no | Landscape orientation; default `'Y'::bpchar` |
| `code` | Validation code | character varying(2000) | yes |  | Validation Code |
| `margintop` | Top Margin | numeric(10,0) | yes |  | Top Space in 1/72 inch; default `36` |
| `marginleft` | Left Margin | numeric(10,0) | yes |  | Left Space in 1/72 inch; default `36` |
| `marginright` | Right Margin | numeric(10,0) | yes |  | Right Space in 1/72 inch; default `36` |
| `marginbottom` | Bottom Margin | numeric(10,0) | yes |  | Bottom Space in 1/72 inch; default `36` |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `sizex` | Size X | numeric |  |  | X (horizontal) dimension size |
| `sizey` | Size Y | numeric |  |  | Y (vertical) dimension size |
| `dimensionunits` | Dimension Units | character(1) |  | `I` Inch, `M` MM | Units of Dimension |
| `ad_printpaper_uu` | AD_PrintPaper_UU | character varying(36) |  |  | AD_PrintPaper_UU; default `NULL::character varying` |

key is given for 1 of 22 rows only: `ad_printpaper_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `ad_printpaper.ad_printpaper_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printpaper.ad_printpaper_islandscape_check` | `islandscape = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_LANGUAGE](../../../source/data-model/ad/ad_language.md) | ad_language.ad_printpaper_id → ad_printpaper.ad_printpaper_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformat.ad_printpaper_id → ad_printpaper.ad_printpaper_id | NO ACTION |

```mermaid
erDiagram
  AD_PRINTPAPER ||--o{ AD_LANGUAGE : ""
  AD_PRINTPAPER ||--o{ AD_PRINTFORMAT : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DIMENSIONUNITS` | `I` | Inch |
| `DIMENSIONUNITS` | `M` | MM |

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
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | AD_PRINTPAPER_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_printpaper.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
