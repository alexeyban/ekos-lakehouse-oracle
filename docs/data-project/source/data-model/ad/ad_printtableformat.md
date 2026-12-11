---
title: "AD_PRINTTABLEFORMAT"
order: 126
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.343018
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PRINTTABLEFORMAT

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintTableFormat`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_printtableformat_id` | numeric(10,0) | PK | yes | Print Table Format |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `hdr_printfont_id` | numeric(10,0) |  |  | Header Row Font | [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  |  |
| `hdrtextfg_printcolor_id` | numeric(10,0) |  |  | Header Row Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `hdrtextbg_printcolor_id` | numeric(10,0) |  |  | Header Row BG Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `hdrline_printcolor_id` | numeric(10,0) |  |  | Header Line Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `funct_printfont_id` | numeric(10,0) |  |  | Function Font | [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  |  |
| `functbg_printcolor_id` | numeric(10,0) |  |  | Function BG Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `functfg_printcolor_id` | numeric(10,0) |  |  | Function Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `line_printcolor_id` | numeric(10,0) |  |  | Line Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `ispaintboundarylines` | character(1) |  | yes | Paint Boundary Lines |  |  |  |
| `ispainthlines` | character(1) |  | yes | Paint Horizontal Lines |  |  |  |
| `ispaintvlines` | character(1) |  | yes | Paint Vertical Lines |  |  |  |
| `isprintfunctionsymbols` | character(1) |  | yes | Print Function Symbols |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `imageurl` | character varying(120) |  |  | Image URL |  |  |  |
| `headerleft` | character varying(255) |  |  | Header Left |  |  |  |
| `headercenter` | character varying(255) |  |  | Header Center |  |  |  |
| `headerright` | character varying(255) |  |  | Header Right |  |  |  |
| `footerleft` | character varying(255) |  |  | Footer Left |  |  |  |
| `footercenter` | character varying(255) |  |  | Footer Center |  |  |  |
| `footerright` | character varying(255) |  |  | Footer Right |  |  |  |
| `imageisattached` | character(1) |  |  | Image attached |  |  |  |
| `hdrstroke` | numeric |  |  | Header Stroke |  |  |  |
| `linestroke` | numeric |  |  | Line Stroke |  |  |  |
| `hdrstroketype` | character(1) |  |  | Header Stroke Type |  |  |  |
| `linestroketype` | character(1) |  |  | Line Stroke Type |  |  |  |
| `ispaintheaderlines` | character(1) |  | yes | Paint Header Lines |  |  |  |
| `ad_image_id` | numeric(10,0) |  |  | Image | [AD_IMAGE](../../../source/data-model/ad/ad_image.md) |  |  |
| `ismultilineheader` | character(1) |  | yes | Multi Line Header |  |  |  |
| `ad_printtableformat_uu` | character varying(36) |  |  | AD_PrintTableFormat_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.ad_printtableformat.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
