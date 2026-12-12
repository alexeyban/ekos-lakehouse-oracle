---
title: "PP_PRODUCT_BOMLINE"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.fe7af5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_PRODUCT_BOMLINE

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Product_BOMLine`, access level 3 - Client - Org.

## Columns

32 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `feature` | Feature | character varying(30) |  |  |  | Indicated the Feature for Product Configure |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `assay` | Quantity Assay | numeric |  |  |  | Indicated the Quantity Assay to use into Quality Order |
| `backflushgroup` | Backflush Group | character varying(20) |  |  |  | The Grouping Components to the Backflush |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  |  | Unit of Measure |
| `componenttype` | Component Type | character(2) |  |  | `BY` By-Product, `CO` Component, `CP` Co-Product, [6 more](#codes) | Component Type for a Bill of Material or Formula; default `'CO'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `forecast` | Forecast | numeric |  |  |  | Indicated the % of participation this component into a of the BOM Planning |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `iscritical` | Is Critical Component | character(1) |  |  | `Y` yes, `N` no | Indicate that a Manufacturing Order can not begin without have this component; default `'N'::bpchar` |
| `isqtypercentage` | Is Qty Percentage | character(1) |  |  | `Y` yes, `N` no | Indicate that this component is based in % Quantity |
| `issuemethod` | Issue Method | character(1) |  |  | `0` Issue, `1` Backflush, `2` Floor Stock | There are two methods for issue the components to Manufacturing Order; default `'1'::bpchar` |
| `leadtimeoffset` | Lead Time Offset | numeric(10,0) |  |  |  | Optional Lead Time offset before starting production |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance |
| `m_changenotice_id` | Change Notice | numeric(10,0) | → [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  | Bill of Materials (Engineering) Change Notice (Version) |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `pp_product_bomline_id` | BOM Line | numeric(10,0) | PK | yes |  | BOM Line |
| `pp_product_bom_id` | BOM &amp; Formula | numeric(10,0) | → [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | yes |  | BOM &amp; Formula |
| `qtybom` | Quantity | numeric |  |  |  | Indicate the Quantity use in this BOM |
| `qtybatch` | Quantity in % | numeric |  |  |  | Indicate the Quantity % use in this Formula |
| `scrap` | Scrap % | numeric |  |  |  | Indicate the Scrap %  for calculate the Scrap Quantity |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `validfrom` | Valid from | timestamp without time zone |  |  |  | Valid from including this date (first day) |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `costallocationperc` | Cost Allocation Percent | numeric |  |  |  | Cost allocation percent in case of a co-product.; default `(0)::numeric` |
| `pp_product_bomline_uu` | PP_Product_BOMLine_UU | character varying(36) |  |  |  | PP_Product_BOMLine_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pp_product_bomline.pp_product_bomline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_product_bomline.pp_product_bomline_iscritical_check` | `iscritical = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_product_bomline.pp_product_bomline_isqtypercentage_check` | `isqtypercentage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_UOM](../../../source/data-model/c/c_uom.md) | pp_product_bomline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_product_bomline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | pp_product_bomline.m_changenotice_id → m_changenotice.m_changenotice_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_product_bomline.m_product_id → m_product.m_product_id | NO ACTION |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | pp_product_bomline.pp_product_bom_id → pp_product_bom.pp_product_bom_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PP_PRODUCT_BOMLINE_TRL](../../../source/data-model/pp/pp_product_bomline_trl.md) | pp_product_bomline_trl.pp_product_bomline_id → pp_product_bomline.pp_product_bomline_id | NO ACTION |

```mermaid
erDiagram
  C_UOM ||--o{ PP_PRODUCT_BOMLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ PP_PRODUCT_BOMLINE : ""
  M_CHANGENOTICE ||--o{ PP_PRODUCT_BOMLINE : ""
  M_PRODUCT ||--o{ PP_PRODUCT_BOMLINE : ""
  PP_PRODUCT_BOM ||--o{ PP_PRODUCT_BOMLINE : ""
  PP_PRODUCT_BOMLINE ||--o{ PP_PRODUCT_BOMLINE_TRL : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `COMPONENTTYPE` | `BY` | By-Product |
| `COMPONENTTYPE` | `CO` | Component |
| `COMPONENTTYPE` | `CP` | Co-Product |
| `COMPONENTTYPE` | `OP` | Option |
| `COMPONENTTYPE` | `PH` | Phantom |
| `COMPONENTTYPE` | `PK` | Packing |
| `COMPONENTTYPE` | `PL` | Planning |
| `COMPONENTTYPE` | `TL` | Tools |
| `COMPONENTTYPE` | `VA` | Variant |
| `ISSUEMETHOD` | `0` | Issue |
| `ISSUEMETHOD` | `1` | Backflush |
| `ISSUEMETHOD` | `2` | Floor Stock |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 22 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| routine | [Bomqtyonhand](../../../source/logic/bomqtyonhand.md) |
| routine | [BomqtyonhandASI](../../../source/logic/bomqtyonhandasi.md) |
| routine | [Bomqtyordered](../../../source/logic/bomqtyordered.md) |
| routine | [BomqtyorderedASI](../../../source/logic/bomqtyorderedasi.md) |
| routine | [Bomqtyreserved](../../../source/logic/bomqtyreserved.md) |
| routine | [BomqtyreservedASI](../../../source/logic/bomqtyreservedasi.md) |
| routine | `RV_PP_PRODUCT_BOMLINE` |
| routine | `c_invoice_linetax_v` |
| routine | `c_invoice_linetax_vt` |
| routine | `c_order_linetax_v` |
| routine | `c_order_linetax_vt` |
| routine | `m_inout_line_v` |
| routine | `m_inout_line_vt` |
| routine | `m_product_bom` |
| routine | `pp_product_bomline_v` |
| routine | `pp_product_bomline_vt` |
| routine | `rv_m_product_whereused_v` |
| routine | `rv_pp_cost_bomline` |
| routine | `rv_pp_product_bomline` |
| routine | `t_bomline_costs` |

## Schema history

43 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-09-29T16:00 | i8.2z | `modify_column` | IssueMethod | IDEMPIERE-1250 |
| 2021-09-29T16:00 | i8.2z | `modify_column` | IssueMethod | IDEMPIERE-1250 |
| 2021-09-29T16:00 | i8.2z | `modify_column` | ValidFrom | IDEMPIERE-1250 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_product_bomline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
