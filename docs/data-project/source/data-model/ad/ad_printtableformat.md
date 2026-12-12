---
title: "AD_PRINTTABLEFORMAT"
order: 126
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b011d8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PRINTTABLEFORMAT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintTableFormat`, access level 6 - System - Client.

## Columns

39 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_printtableformat_id` | Print Table Format | numeric(10,0) | PK | yes |  | Table Format in Reports |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `hdr_printfont_id` | Header Row Font | numeric(10,0) | → [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) (code) |  |  | Header row Font |
| `hdrtextfg_printcolor_id` | Header Row Color | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) (code) |  |  | Foreground color if the table header row |
| `hdrtextbg_printcolor_id` | Header Row BG Color | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) (code) |  |  | Background color of header row |
| `hdrline_printcolor_id` | Header Line Color | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) (code) |  |  | Table header row line color |
| `funct_printfont_id` | Function Font | numeric(10,0) | → [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  |  | Function row Font |
| `functbg_printcolor_id` | Function BG Color | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  | Function Background Color |
| `functfg_printcolor_id` | Function Color | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) (code) |  |  | Function Foreground Color |
| `line_printcolor_id` | Line Color | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) (code) |  |  | Table line color |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `ispaintboundarylines` | Paint Boundary Lines | character(1) |  | yes | `Y` yes, `N` no | Paint table boundary lines; default `'N'::bpchar` |
| `ispainthlines` | Paint Horizontal Lines | character(1) |  | yes | `Y` yes, `N` no | Paint horizontal lines; default `'N'::bpchar` |
| `ispaintvlines` | Paint Vertical Lines | character(1) |  | yes | `Y` yes, `N` no | Paint vertical lines; default `'N'::bpchar` |
| `isprintfunctionsymbols` | Print Function Symbols | character(1) |  | yes | `Y` yes, `N` no | Print Symbols for Functions (Sum, Average, Count); default `'Y'::bpchar` |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `imageurl` | Image URL | character varying(120) |  |  |  | URL of  image |
| `headerleft` | Header Left | character varying(255) |  |  |  | Content of the left portion of the header. |
| `headercenter` | Header Center | character varying(255) |  |  |  | Content of the center portion of the header. |
| `headerright` | Header Right | character varying(255) |  |  |  | Content of the right portion of the header. |
| `footerleft` | Footer Left | character varying(255) |  |  |  | Content of the left portion of the footer. |
| `footercenter` | Footer Center | character varying(255) |  |  |  | Content of the center portion of the footer. |
| `footerright` | Footer Right | character varying(255) |  |  |  | Content of the right portion of the footer. |
| `imageisattached` | Image attached | character(1) |  |  | `Y` yes, `N` no | The image to be printed is attached to the record; default `'N'::bpchar` |
| `hdrstroke` | Header Stroke | numeric |  |  |  | Width of the Header Line Stroke |
| `linestroke` | Line Stroke | numeric |  |  |  | Width of the Line Stroke |
| `hdrstroketype` | Header Stroke Type | character(1) |  |  | `2` Dash-Dotted Line, `D` Dashed Line, `S` Solid Line, [1 more](#codes) | Type of the Header Line Stroke |
| `linestroketype` | Line Stroke Type | character(1) |  |  | `2` Dash-Dotted Line, `D` Dashed Line, `S` Solid Line, [1 more](#codes) | Type of the Line Stroke |
| `ispaintheaderlines` | Paint Header Lines | character(1) |  | yes | `Y` yes, `N` no | Paint Lines over/under the Header Line; default `'Y'::bpchar` |
| `ad_image_id` | Image | numeric(10,0) | → [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  | Image or Icon |
| `ismultilineheader` | Multi Line Header | character(1) |  | yes | `Y` yes, `N` no | Print column headers on multiple lines if necessary.; default `'N'::bpchar` |
| `ad_printtableformat_uu` | AD_PrintTableFormat_UU | character varying(36) |  |  |  | AD_PrintTableFormat_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `ad_printtableformat.ad_printtableformat_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printtableformat.ad_printtableformat_ismultilineheader_check` | `ismultilineheader = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_IMAGE](../../../source/data-model/ad/ad_image.md) | ad_printtableformat.ad_image_id → ad_image.ad_image_id | NO ACTION |
| [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | ad_printtableformat.functbg_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) | ad_printtableformat.funct_printfont_id → ad_printfont.ad_printfont_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformat.ad_printtableformat_id → ad_printtableformat.ad_printtableformat_id | NO ACTION |

```mermaid
erDiagram
  AD_IMAGE ||--o{ AD_PRINTTABLEFORMAT : ""
  AD_PRINTCOLOR ||--o{ AD_PRINTTABLEFORMAT : ""
  AD_PRINTFONT ||--o{ AD_PRINTTABLEFORMAT : ""
  AD_PRINTTABLEFORMAT ||--o{ AD_PRINTFORMAT : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `HDRSTROKETYPE` | `2` | Dash-Dotted Line |
| `HDRSTROKETYPE` | `D` | Dashed Line |
| `HDRSTROKETYPE` | `S` | Solid Line |
| `HDRSTROKETYPE` | `d` | Dotted Line |
| `LINESTROKETYPE` | `2` | Dash-Dotted Line |
| `LINESTROKETYPE` | `D` | Dashed Line |
| `LINESTROKETYPE` | `S` | Solid Line |
| `LINESTROKETYPE` | `d` | Dotted Line |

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

52 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_printtableformat.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
