---
title: "AD_PRINTFORMATITEM"
order: 117
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9d0f9e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# AD_PRINTFORMATITEM

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintFormatItem`, access level 7 - System - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_printformatitem_id` | numeric(10,0) | PK | yes | Print Format Item |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `ad_printformat_id` | numeric(10,0) |  | yes | Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `printname` | character varying(2000) |  |  | Print Text |  |  |  |
| `isprinted` | character(1) |  | yes | Printed |  |  |  |
| `printareatype` | character(1) |  | yes | Area |  |  |  |
| `seqno` | numeric(10,0) |  | yes | Sequence |  |  |  |
| `printformattype` | character(1) |  | yes | Format Type |  |  |  |
| `ad_column_id` | numeric(10,0) |  |  | Column | [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  |
| `ad_printformatchild_id` | numeric(10,0) |  |  | Included Print Format | [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  |
| `isrelativeposition` | character(1) |  | yes | Relative Position |  |  |  |
| `isnextline` | character(1) |  | yes | Next Line |  |  |  |
| `xspace` | numeric(10,0) |  | yes | X Space |  |  |  |
| `yspace` | numeric(10,0) |  | yes | Y Space |  |  |  |
| `xposition` | numeric(10,0) |  | yes | X Position |  |  |  |
| `yposition` | numeric(10,0) |  | yes | Y Position |  |  |  |
| `maxwidth` | numeric(10,0) |  | yes | Max Width |  |  |  |
| `isheightoneline` | character(1) |  | yes | One Line Only |  |  |  |
| `maxheight` | numeric(10,0) |  | yes | Max Height |  |  |  |
| `fieldalignmenttype` | character(1) |  | yes | Field Alignment |  |  |  |
| `linealignmenttype` | character(1) |  | yes | Line Alignment |  |  |  |
| `ad_printcolor_id` | numeric(10,0) |  |  | Print Color | [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  |
| `ad_printfont_id` | numeric(10,0) |  |  | Print Font | [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  |  |
| `isorderby` | character(1) |  | yes | Order by |  |  |  |
| `sortno` | numeric(10,0) |  | yes | Record Sort No |  |  |  |
| `isgroupby` | character(1) |  | yes | Group by |  |  |  |
| `ispagebreak` | character(1) |  | yes | Page break |  |  |  |
| `issummarized` | character(1) |  | yes | Calculate Sum (&#931;) |  |  |  |
| `imageisattached` | character(1) |  | yes | Image attached |  |  |  |
| `imageurl` | character varying(120) |  |  | Image URL |  |  |  |
| `isaveraged` | character(1) |  | yes | Calculate Mean (&#956;) |  |  |  |
| `iscounted` | character(1) |  | yes | Calculate Count (&#8470;) |  |  |  |
| `issetnlposition` | character(1) |  | yes | Set NL Position |  |  |  |
| `issuppressnull` | character(1) |  | yes | Suppress Null |  |  |  |
| `belowcolumn` | numeric(10,0) |  |  | Below Column |  |  |  |
| `ad_printgraph_id` | numeric(10,0) |  |  | Graph | [AD_PRINTGRAPH](../../../source/data-model/ad/ad_printgraph.md) |  |  |
| `isfixedwidth` | character(1) |  | yes | Fixed Width |  |  |  |
| `isnextpage` | character(1) |  | yes | Next Page |  |  |  |
| `printnamesuffix` | character varying(60) |  |  | Print Label Suffix |  |  |  |
| `ismincalc` | character(1) |  | yes | Calculate Minimum (&#8595;) |  |  |  |
| `ismaxcalc` | character(1) |  | yes | Calculate Maximum (&#8593;) |  |  |  |
| `isrunningtotal` | character(1) |  | yes | Running Total |  |  |  |
| `runningtotallines` | numeric(10,0) |  |  | Running Total Lines |  |  |  |
| `isvariancecalc` | character(1) |  | yes | Calculate Variance (&#963;²) |  |  |  |
| `isdeviationcalc` | character(1) |  | yes | Calculate Deviation (&#963;) |  |  |  |
| `isfilledrectangle` | character(1) |  | yes | Fill Shape |  |  |  |
| `linewidth` | numeric(10,0) |  |  | Line Width |  |  |  |
| `arcdiameter` | numeric(10,0) |  |  | Arc Diameter |  |  |  |
| `shapetype` | character(1) |  |  | Shape Type |  |  |  |
| `iscentrallymaintained` | character(1) |  | yes | Centrally maintained |  |  |  |
| `isimagefield` | character(1) |  | yes | Image Field |  |  |  |
| `barcodetype` | character(3) |  |  | Barcode Type |  |  |  |
| `formatpattern` | character varying(60) |  |  | Format Pattern |  |  |  |
| `issuppressrepeats` | character(1) |  | yes | Suppress Repeats |  |  |  |
| `ad_printformatitem_uu` | character varying(36) |  |  | AD_PrintFormatItem_UU |  |  |  |
| `isdesc` | character(1) |  | yes | Descending |  |  |  |
| `isprintbarcodetext` | character(1) |  | yes | Print Barcode Text |  |  |  |
| `displaylogic` | character varying(2000) |  |  | Display Logic |  |  |  |
| `script` | character varying(2000) |  |  | Script |  |  |  |
| `isprintinstanceattributes` | character(1) |  | yes | Print Attributes |  |  |  |
| `ad_fieldstyle_id` | numeric(10,0) |  |  | Field Style | [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `ad_printformatitem.ad_printformatitem_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_isdesc_check` | `isdesc = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_isgroupby_check` | `isgroupby = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_isheightoneline_check` | `isheightoneline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_isnextline_check` | `isnextline = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_isorderby_check` | `isorderby = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_ispagebreak_check` | `ispagebreak = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_isprintbarcodetext_check` | `isprintbarcodetext = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_isprinted_check` | `isprinted = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_isprintinstanceattributes_check` | `isprintinstanceattributes = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_isrelativeposition_check` | `isrelativeposition = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_issummarized_check` | `issummarized = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `ad_printformatitem.ad_printformatitem_issuppressrepeats_check` | `issuppressrepeats = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_COLUMN](../../../source/data-model/ad/ad_column.md) | ad_printformatitem.ad_column_id → ad_column.ad_column_id | NO ACTION |
| [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) | ad_printformatitem.ad_printcolor_id → ad_printcolor.ad_printcolor_id | NO ACTION |
| [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) | ad_printformatitem.ad_printfont_id → ad_printfont.ad_printfont_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printformatitem.ad_printformatchild_id → ad_printformat.ad_printformat_id | SET NULL |
| [AD_PRINTGRAPH](../../../source/data-model/ad/ad_printgraph.md) | ad_printformatitem.ad_printgraph_id → ad_printgraph.ad_printgraph_id | NO ACTION |
| [AD_STYLE](../../../source/data-model/ad/ad_style.md) | ad_printformatitem.ad_fieldstyle_id → ad_style.ad_style_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_PRINTFORMATITEM_TRL](../../../source/data-model/ad/ad_printformatitem_trl.md) | ad_printformatitem_trl.ad_printformatitem_id → ad_printformatitem.ad_printformatitem_id | CASCADE |
| [AD_PRINTGRAPH](../../../source/data-model/ad/ad_printgraph.md) | ad_printgraph.data_printformatitem_id → ad_printformatitem.ad_printformatitem_id | NO ACTION |

```mermaid
erDiagram
  AD_COLUMN ||--o{ AD_PRINTFORMATITEM : ""
  AD_PRINTCOLOR ||--o{ AD_PRINTFORMATITEM : ""
  AD_PRINTFONT ||--o{ AD_PRINTFORMATITEM : ""
  AD_PRINTFORMAT ||--o{ AD_PRINTFORMATITEM : ""
  AD_PRINTFORMATITEM ||--o{ AD_PRINTFORMATITEM_TRL : ""
  AD_PRINTFORMATITEM ||--o{ AD_PRINTGRAPH : ""
  AD_PRINTGRAPH ||--o{ AD_PRINTFORMATITEM : ""
  AD_STYLE ||--o{ AD_PRINTFORMATITEM : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 6 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, update |  |  |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |  |  |
| component | `org.adempiere.pipo.handlers` | read |  |  |
| routine | `rv_printformatdetail` | read |  |  |

## Schema history

55 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-12-12T12:12 | iD13 | `add_column` | ScaleFactor | IDEMPIERE-6789 |
| 2025-12-12T12:12 | iD13 | `add_column` | ScaleFactor | IDEMPIERE-6789 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-02-28T09:01 | iD10 | `add_column` | AD_FieldStyle_ID | IDEMPIERE-5206 |
| 2022-02-28T09:01 | iD10 | `add_constraint` |  | IDEMPIERE-5206 |
| 2022-02-28T09:01 | iD10 | `add_column` | AD_FieldStyle_ID | IDEMPIERE-5206 |
| 2022-02-28T09:01 | iD10 | `add_constraint` |  | IDEMPIERE-5206 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.AD_PrintFormatChild_ID.nullable` | unexplained |
| `model_column_missing` | `columns.ScaleFactor` | unexplained |

## Notes

<!-- ekos:manual id="table.ad_printformatitem.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
