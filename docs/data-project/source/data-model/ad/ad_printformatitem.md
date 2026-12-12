---
title: "AD_PRINTFORMATITEM"
order: 117
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.98540a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PRINTFORMATITEM

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintFormatItem`, access level 7 - System - Client - Org.

## Columns

68 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_printformatitem_id` | Print Format Item | numeric(10,0) | PK | yes |  | Item/Column in the Print format |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `ad_printformat_id` | Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) (code) | yes |  | Data Print Format |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `printname` | Print Text | character varying(2000) |  |  |  | The label text to be printed on a document or correspondence. |
| `isprinted` | Printed | character(1) |  | yes | `Y` yes, `N` no | Indicates if this document / line is printed; default `'Y'::bpchar` |
| `printareatype` | Area | character(1) |  | yes | `C` Content, `F` Footer, `H` Header | Print Area |
| `seqno` | Sequence | numeric(10,0) |  | yes |  | Method of ordering records; lowest number comes first |
| `printformattype` | Format Type | character(1) |  | yes | `F` Field, `I` Image, `L` Line, [4 more](#codes) | Print Format Type |
| `ad_column_id` | Column | numeric(10,0) | → [AD_COLUMN](../../../source/data-model/ad/ad_column.md) |  |  | Column in the table |
| `ad_printformatchild_id` | Included Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  |  | Print format that is included here. |
| `isrelativeposition` | Relative Position | character(1) |  | yes | `Y` yes, `N` no | The item is relative positioned (not absolute); default `'Y'::bpchar` |
| `isnextline` | Next Line | character(1) |  | yes | `Y` yes, `N` no | Print item on next line; default `'Y'::bpchar` |
| `xspace` | X Space | numeric(10,0) |  | yes |  | Relative X (horizontal) space in 1/72 of an inch |
| `yspace` | Y Space | numeric(10,0) |  | yes |  | Relative Y (vertical) space in 1/72 of an inch |
| `xposition` | X Position | numeric(10,0) |  | yes |  | Absolute X (horizontal) position in 1/72 of an inch |
| `yposition` | Y Position | numeric(10,0) |  | yes |  | Absolute Y (vertical) position in 1/72 of an inch |
| `maxwidth` | Max Width | numeric(10,0) |  | yes |  | Maximum Width in 1/72 if an inch - 0 = no restriction |
| `isheightoneline` | One Line Only | character(1) |  | yes | `Y` yes, `N` no | If selected, only one line is printed; default `'Y'::bpchar` |
| `maxheight` | Max Height | numeric(10,0) |  | yes |  | Maximum Height in 1/72 if an inch - 0 = no restriction |
| `fieldalignmenttype` | Field Alignment | character(1) |  | yes | `B` Block, `C` Center, `D` Default, [2 more](#codes) | Field Text Alignment |
| `linealignmenttype` | Line Alignment | character(1) |  | yes | `C` Center, `L` Leading (left), `T` Trailing (right), [1 more](#codes) | Line Alignment |
| `ad_printcolor_id` | Print Color | numeric(10,0) | → [AD_PRINTCOLOR](../../../source/data-model/ad/ad_printcolor.md) |  |  | Color used for printing and display |
| `ad_printfont_id` | Print Font | numeric(10,0) | → [AD_PRINTFONT](../../../source/data-model/ad/ad_printfont.md) |  |  | Maintain Print Font |
| `isorderby` | Order by | character(1) |  | yes | `Y` yes, `N` no | Include in sort order; default `'N'::bpchar` |
| `sortno` | Record Sort No | numeric(10,0) |  | yes |  | Determines in what order the records are displayed |
| `isgroupby` | Group by | character(1) |  | yes | `Y` yes, `N` no | After a group change, totals, etc. are printed; default `'N'::bpchar` |
| `ispagebreak` | Page break | character(1) |  | yes | `Y` yes, `N` no | Start with new page; default `'N'::bpchar` |
| `issummarized` | Calculate Sum (&#931;) | character(1) |  | yes | `Y` yes, `N` no | Calculate the Sum of numeric content or length; default `'N'::bpchar` |
| `imageisattached` | Image attached | character(1) |  | yes | `Y` yes, `N` no | The image to be printed is attached to the record; default `'N'::bpchar` |
| `imageurl` | Image URL | character varying(120) |  |  |  | URL of  image |
| `isaveraged` | Calculate Mean (&#956;) | character(1) |  | yes | `Y` yes, `N` no | Calculate Average of numeric content or length; default `'N'::bpchar` |
| `iscounted` | Calculate Count (&#8470;) | character(1) |  | yes | `Y` yes, `N` no | Count number of not empty elements; default `'N'::bpchar` |
| `issetnlposition` | Set NL Position | character(1) |  | yes | `Y` yes, `N` no | Set New Line Position; default `'N'::bpchar` |
| `issuppressnull` | Suppress Null | character(1) |  | yes | `Y` yes, `N` no | Suppress columns or elements with NULL value; named like personal data (national id) but a yes/no flag; default `'N'::bpchar` |
| `belowcolumn` | Below Column | numeric(10,0) |  |  |  | Print this column below the column index entered |
| `ad_printgraph_id` | Graph | numeric(10,0) | → [AD_PRINTGRAPH](../../../source/data-model/ad/ad_printgraph.md) |  |  | Graph included in Reports |
| `isfixedwidth` | Fixed Width | character(1) |  | yes | `Y` yes, `N` no | Column has a fixed width; default `'N'::bpchar` |
| `isnextpage` | Next Page | character(1) |  | yes | `Y` yes, `N` no | The column is printed on the next page; default `'N'::bpchar` |
| `printnamesuffix` | Print Label Suffix | character varying(60) |  |  |  | The label text to be printed on a document or correspondence after the field |
| `ismincalc` | Calculate Minimum (&#8595;) | character(1) |  | yes | `Y` yes, `N` no | Calculate the minimum amount; default `'N'::bpchar` |
| `ismaxcalc` | Calculate Maximum (&#8593;) | character(1) |  | yes | `Y` yes, `N` no | Calculate the maximum amount; default `'N'::bpchar` |
| `isrunningtotal` | Running Total | character(1) |  | yes | `Y` yes, `N` no | Create a running total (sum); default `'N'::bpchar` |
| `runningtotallines` | Running Total Lines | numeric(10,0) |  |  |  | Create Running Total Lines (page break) every x lines |
| `isvariancecalc` | Calculate Variance (&#963;²) | character(1) |  | yes | `Y` yes, `N` no | Calculate Variance; default `'N'::bpchar` |
| `isdeviationcalc` | Calculate Deviation (&#963;) | character(1) |  | yes | `Y` yes, `N` no | Calculate Standard Deviation; default `'N'::bpchar` |
| `isfilledrectangle` | Fill Shape | character(1) |  | yes | `Y` yes, `N` no | Fill the shape with the color selected; default `'N'::bpchar` |
| `linewidth` | Line Width | numeric(10,0) |  |  |  | Width of the lines |
| `arcdiameter` | Arc Diameter | numeric(10,0) |  |  |  | Arc Diameter for rounded Rectangles |
| `shapetype` | Shape Type | character(1) |  |  | `3` 3D Rectangle, `N` Normal Rectangle, `O` Oval, [1 more](#codes) | Type of the shape to be painted |
| `iscentrallymaintained` | Centrally maintained | character(1) |  | yes | `Y` yes, `N` no | Information maintained in System Element table; default `'Y'::bpchar` |
| `isimagefield` | Image Field | character(1) |  | yes | `Y` yes, `N` no | The image is retrieved from the data column; default `'N'::bpchar` |
| `barcodetype` | Barcode Type | character(3) |  |  | `28A` Code 128 A character set, `28B` Code 128 B character set, `28C` Code 128 C character set, [25 more](#codes) | Type of barcode |
| `formatpattern` | Format Pattern | character varying(60) |  |  |  | The pattern used to format a number or date. |
| `issuppressrepeats` | Suppress Repeats | character(1) |  | yes | `Y` yes, `N` no | Suppress repeated elements in column.; default `'N'::bpchar` |
| `ad_printformatitem_uu` | AD_PrintFormatItem_UU | character varying(36) |  |  |  | AD_PrintFormatItem_UU; default `NULL::character varying` |
| `isdesc` | Descending | character(1) |  | yes | `Y` yes, `N` no | Sort your data using a SQL Desc Order By statement; default `'N'::bpchar` |
| `isprintbarcodetext` | Print Barcode Text | character(1) |  | yes | `Y` yes, `N` no | Print barcode text at the bottom of barcode; default `'Y'::bpchar` |
| `displaylogic` | Display Logic | character varying(2000) |  |  |  | If the Field is displayed, the result determines if the field is actually displayed; default `NULL::character varying` |
| `script` | Script | character varying(2000) |  |  |  | Dynamic Java Language Script to calculate result; default `NULL::character varying` |
| `isprintinstanceattributes` | Print Attributes | character(1) |  | yes | `Y` yes, `N` no | Print each attributes as report column instead of printing the description of attribute set instance; default `'N'::bpchar` |
| `ad_fieldstyle_id` | Field Style | numeric(10,0) | → [AD_STYLE](../../../source/data-model/ad/ad_style.md) |  |  | Field CSS Style; default `NULL::numeric` |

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

## Codes

The values the application's code names for 6 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `BARCODETYPE` | `28A` | Code 128 A character set |
| `BARCODETYPE` | `28B` | Code 128 B character set |
| `BARCODETYPE` | `28C` | Code 128 C character set |
| `BARCODETYPE` | `2o9` | Codabar 2 of 7 linear |
| `BARCODETYPE` | `39C` | Code 39 with Checksum |
| `BARCODETYPE` | `39c` | Code 39 w/o Checksum |
| `BARCODETYPE` | `3O9` | Code 39  3 of 9 linear with Checksum |
| `BARCODETYPE` | `3o9` | Code 39  3 of 9 linear w/o Checksum |
| `BARCODETYPE` | `417` | PDF417 two dimensional |
| `BARCODETYPE` | `C14` | SCC-14 shipping code UCC/EAN 128 |
| `BARCODETYPE` | `C18` | SSCC-18 number UCC/EAN 128 |
| `BARCODETYPE` | `C28` | Code 128 dynamically switching |
| `BARCODETYPE` | `C39` | Code 39 linear with Checksum |
| `BARCODETYPE` | `COD` | Codeabar linear |
| `BARCODETYPE` | `E13` | EAN 13 |
| `BARCODETYPE` | `E28` | EAN 128 |
| `BARCODETYPE` | `GTN` | Global Trade Item No GTIN UCC/EAN 128 |
| `BARCODETYPE` | `MON` | Codabar Monarch linear |
| `BARCODETYPE` | `NW7` | Codabar NW-7 linear |
| `BARCODETYPE` | `QRC` | QR Code |
| `BARCODETYPE` | `SID` | Shipment ID number UCC/EAN 128 |
| `BARCODETYPE` | `U28` | UCC 128 |
| `BARCODETYPE` | `UPA` | UPC-A |
| `BARCODETYPE` | `US3` | Code 39 USD3 with Checksum |
| `BARCODETYPE` | `US4` | Codabar USD-4 linear |
| `BARCODETYPE` | `USP` | US Postal Service UCC/EAN 128 |
| `BARCODETYPE` | `c39` | Code 39 linear w/o Checksum |
| `BARCODETYPE` | `us3` | Code 39 USD3 w/o Checksum |
| `FIELDALIGNMENTTYPE` | `B` | Block |
| `FIELDALIGNMENTTYPE` | `C` | Center |
| `FIELDALIGNMENTTYPE` | `D` | Default |
| `FIELDALIGNMENTTYPE` | `L` | Leading (left) |
| `FIELDALIGNMENTTYPE` | `T` | Trailing (right) |
| `LINEALIGNMENTTYPE` | `C` | Center |
| `LINEALIGNMENTTYPE` | `L` | Leading (left) |
| `LINEALIGNMENTTYPE` | `T` | Trailing (right) |
| `LINEALIGNMENTTYPE` | `X` | None |
| `PRINTAREATYPE` | `C` | Content |
| `PRINTAREATYPE` | `F` | Footer |
| `PRINTAREATYPE` | `H` | Header |
| `PRINTFORMATTYPE` | `F` | Field |
| `PRINTFORMATTYPE` | `I` | Image |
| `PRINTFORMATTYPE` | `L` | Line |
| `PRINTFORMATTYPE` | `P` | Print Format |
| `PRINTFORMATTYPE` | `R` | Rectangle |
| `PRINTFORMATTYPE` | `S` | Script |
| `PRINTFORMATTYPE` | `T` | Text |
| `SHAPETYPE` | `3` | 3D Rectangle |
| `SHAPETYPE` | `N` | Normal Rectangle |
| `SHAPETYPE` | `O` | Oval |
| `SHAPETYPE` | `R` | Round Rectangle |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 6 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update |
| routine | [AD_Synchronize](../../../source/logic/ad_synchronize.md) | read, update |
| component | `org.adempiere.pipo.handlers` | read |
| routine | `rv_printformatdetail` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_printformatitem.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
