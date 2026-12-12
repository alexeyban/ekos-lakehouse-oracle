---
title: "PP_ORDER_BOMLINE"
order: 6
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.666add
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# PP_ORDER_BOMLINE

Area [PP](../../../source/data-model/pp/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.eevolution.model.X_PP_Order_BOMLine`, access level 3 - Client - Org.

## Columns

44 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `feature` | Feature | character varying(30) |  |  |  | Indicated the Feature for Product Configure |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `backflushgroup` | Backflush Group | character varying(30) |  |  |  | The Grouping Components to the Backflush |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) | yes |  | Unit of Measure |
| `componenttype` | Component Type | character(2) |  |  | `BY` By-Product, `CO` Component, `CP` Co-Product, [6 more](#codes) | Component Type for a Bill of Material or Formula; default `'CO'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `datedelivered` | Date Delivered | timestamp without time zone |  |  |  | Date when the product was delivered |
| `forecast` | Forecast | numeric |  |  |  | Indicated the % of participation this component into a of the BOM Planning |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system |
| `iscritical` | Is Critical Component | character(1) |  | yes | `Y` yes, `N` no | Indicate that a Manufacturing Order can not begin without have this component |
| `isqtypercentage` | Is Qty Percentage | character(1) |  |  | `Y` yes, `N` no | Indicate that this component is based in % Quantity |
| `issuemethod` | Issue Method | character(1) |  |  | `0` Issue, `1` Backflush, `2` Floor Stock | There are two methods for issue the components to Manufacturing Order |
| `leadtimeoffset` | Lead Time Offset | numeric(10,0) |  |  |  | Optional Lead Time offset before starting production |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance |
| `m_changenotice_id` | Change Notice | numeric(10,0) | → [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) |  |  | Bill of Materials (Engineering) Change Notice (Version) |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  | Warehouse Locator |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `pp_order_bomline_id` | Manufacturing Order BOM Line | numeric(10,0) | PK | yes |  | Manufacturing Order BOM Line |
| `pp_order_bom_id` | Manufacturing Order BOM | numeric(10,0) | → [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) | yes |  | Manufacturing Order BOM |
| `pp_order_id` | Manufacturing Order | numeric(10,0) | → [PP_ORDER](../../../source/data-model/pp/pp_order.md) | yes |  | Manufacturing Order |
| `qtybom` | Quantity | numeric |  | yes |  | Indicate the Quantity use in this BOM |
| `qtybatch` | Quantity in % | numeric |  | yes |  | Indicate the Quantity % use in this Formula |
| `qtydelivered` | Delivered Quantity | numeric |  | yes |  | Delivered Quantity |
| `qtyentered` | Quantity | numeric |  |  |  | The Quantity Entered is based on the selected UoM; default `(1)::numeric` |
| `qtypost` | Qty Post | numeric |  | yes |  | Qty Post |
| `qtyreject` | Qty Reject | numeric |  | yes |  | Qty Reject |
| `qtyrequiered` | Qty Required | numeric |  | yes |  | Qty Required |
| `qtyreserved` | Reserved Quantity | numeric |  | yes |  | Reserved Quantity |
| `qtyscrap` | Scrap % | numeric |  | yes |  | Scrap % Quantity for this component |
| `scrap` | Scrap % | numeric |  |  |  | Indicate the Scrap %  for calculate the Scrap Quantity |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `validfrom` | Valid from | timestamp without time zone |  | yes |  | Valid from including this date (first day) |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `validto` | Valid to | timestamp without time zone |  |  |  | Valid to including this date (last day) |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `assay` | Quantity Assay | numeric |  |  |  | Indicated the Quantity Assay to use into Quality Order |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `costallocationperc` | Cost Allocation Percent | numeric |  |  |  | Cost allocation percent in case of a co-product.; default `(0)::numeric` |
| `pp_order_bomline_uu` | PP_Order_BOMLine_UU | character varying(36) |  |  |  | PP_Order_BOMLine_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `pp_order_bomline.pp_order_bomline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_bomline.pp_order_bomline_iscritical_check` | `iscritical = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `pp_order_bomline.pp_order_bomline_isqtypercentage_check` | `isqtypercentage = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 9 rows).

| table | columns |
|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | pp_order_bomline.ad_user_id → ad_user.ad_user_id |
| [C_UOM](../../../source/data-model/c/c_uom.md) | pp_order_bomline.c_uom_id → c_uom.c_uom_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | pp_order_bomline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_CHANGENOTICE](../../../source/data-model/m/m_changenotice.md) | pp_order_bomline.m_changenotice_id → m_changenotice.m_changenotice_id |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | pp_order_bomline.m_locator_id → m_locator.m_locator_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | pp_order_bomline.m_product_id → m_product.m_product_id |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | pp_order_bomline.m_warehouse_id → m_warehouse.m_warehouse_id |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order_bomline.pp_order_id → pp_order.pp_order_id |
| [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) | pp_order_bomline.pp_order_bom_id → pp_order_bom.pp_order_bom_id |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.pp_order_bomline_id → pp_order_bomline.pp_order_bomline_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.pp_order_bomline_id → pp_order_bomline.pp_order_bomline_id | NO ACTION |
| [PP_ORDER_BOMLINE_TRL](../../../source/data-model/pp/pp_order_bomline_trl.md) | pp_order_bomline_trl.pp_order_bomline_id → pp_order_bomline.pp_order_bomline_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ PP_ORDER_BOMLINE : ""
  C_UOM ||--o{ PP_ORDER_BOMLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ PP_ORDER_BOMLINE : ""
  M_CHANGENOTICE ||--o{ PP_ORDER_BOMLINE : ""
  M_LOCATOR ||--o{ PP_ORDER_BOMLINE : ""
  M_PRODUCT ||--o{ PP_ORDER_BOMLINE : ""
  M_WAREHOUSE ||--o{ PP_ORDER_BOMLINE : ""
  PP_ORDER ||--o{ PP_ORDER_BOMLINE : ""
  PP_ORDER_BOM ||--o{ PP_ORDER_BOMLINE : ""
  PP_ORDER_BOMLINE ||--o{ PP_COST_COLLECTOR : ""
  PP_ORDER_BOMLINE ||--o{ PP_MRP : ""
  PP_ORDER_BOMLINE ||--o{ PP_ORDER_BOMLINE_TRL : ""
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

declared: read (all 6 rows).

| actor | name |
|---|---|
| routine | `pp_order_bomline_v` |
| routine | `pp_order_bomline_vt` |
| routine | `rv_pp_order_bomline` |
| routine | `rv_pp_order_receipt_issue` |
| routine | `rv_pp_order_storage` |
| routine | `rv_pp_order_transactions` |

## Schema history

43 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.pp_order_bomline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
