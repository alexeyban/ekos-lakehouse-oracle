---
title: "M_ATTRIBUTESETINSTANCE"
order: 7
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.96c302
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_ATTRIBUTESETINSTANCE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_AttributeSetInstance`, access level 3 - Client - Org.

## Columns

15 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | PK | yes | Product Attribute Set Instance |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_attributeset_id` | Attribute Set | numeric(10,0) | → [M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) |  | Product Attribute Set |
| `serno` | Serial No | character varying(40) |  |  | Product Serial Number |
| `lot` | Lot No | character varying(40) |  |  | Lot number (alphanumeric) |
| `guaranteedate` | Guarantee Date | timestamp without time zone |  |  | Date when guarantee expires |
| `description` | Description | character varying(1023) |  |  | Optional short description of the record |
| `m_lot_id` | Lot | numeric(10,0) | → [M_LOT](../../../source/data-model/m/m_lot.md) |  | Product Lot Definition |
| `m_attributesetinstance_uu` | M_AttributeSetInstance_UU | character varying(36) |  |  | M_AttributeSetInstance_UU; default `NULL::character varying` |

values is given for 1 of 15 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_attributesetinstance.m_attributesetinstance_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTESET](../../../source/data-model/m/m_attributeset.md) | m_attributesetinstance.m_attributeset_id → m_attributeset.m_attributeset_id | NO ACTION |
| [M_LOT](../../../source/data-model/m/m_lot.md) | m_attributesetinstance.m_lot_id → m_lot.m_lot_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [A_ASSET_PRODUCT](../../../source/data-model/a/a_asset_product.md) | a_asset_product.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [C_LANDEDCOSTALLOCATION](../../../source/data-model/c/c_landedcostallocation.md) | c_landedcostallocation.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectissue.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [C_PROJECTISSUEMA](../../../source/data-model/c/c_projectissuema.md) | c_projectissuema.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [C_RFQLINE](../../../source/data-model/c/c_rfqline.md) | c_rfqline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| `I_ASSET` | i_asset.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_ATTRIBUTEINSTANCE](../../../source/data-model/m/m_attributeinstance.md) | m_attributeinstance.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |
| [M_BOMPRODUCT](../../../source/data-model/m/m_bomproduct.md) | m_bomproduct.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_COST](../../../source/data-model/m/m_cost.md) | m_cost.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_COSTHISTORY](../../../source/data-model/m/m_costhistory.md) | m_costhistory.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_COSTQUEUE](../../../source/data-model/m/m_costqueue.md) | m_costqueue.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INOUTLINEMA](../../../source/data-model/m/m_inoutlinema.md) | m_inoutlinema.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_inventoryline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INVENTORYLINEMA](../../../source/data-model/m/m_inventorylinema.md) | m_inventorylinema.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |
| [M_MATCHINV](../../../source/data-model/m/m_matchinv.md) | m_matchinv.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_MATCHPO](../../../source/data-model/m/m_matchpo.md) | m_matchpo.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_movementline.m_attributesetinstanceto_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_MOVEMENTLINEMA](../../../source/data-model/m/m_movementlinema.md) | m_movementlinema.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | m_productionline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_PRODUCTIONLINEMA](../../../source/data-model/m/m_productionlinema.md) | m_productionlinema.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |
| [M_QUALITYTESTRESULT](../../../source/data-model/m/m_qualitytestresult.md) | m_qualitytestresult.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_REQUISITIONLINE](../../../source/data-model/m/m_requisitionline.md) | m_requisitionline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_STORAGEONHAND](../../../source/data-model/m/m_storageonhand.md) | m_storageonhand.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_STORAGERESERVATION](../../../source/data-model/m/m_storagereservation.md) | m_storagereservation.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| `M_STORAGERESERVATIONLOG` | m_storagereservationlog.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_TRANSACTIONALLOCATION](../../../source/data-model/m/m_transactionallocation.md) | m_transactionallocation.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [PP_COST_COLLECTORMA](../../../source/data-model/pp/pp_cost_collectorma.md) | pp_cost_collectorma.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [PP_ORDER_BOM](../../../source/data-model/pp/pp_order_bom.md) | pp_order_bom.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_order_bomline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [PP_ORDER_COST](../../../source/data-model/pp/pp_order_cost.md) | pp_order_cost.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [PP_PRODUCT_BOM](../../../source/data-model/pp/pp_product_bom.md) | pp_product_bom.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [PP_PRODUCT_BOMLINE](../../../source/data-model/pp/pp_product_bomline.md) | pp_product_bomline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| `T_INVENTORYVALUE` | t_inventoryvalue.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |
| `T_TRANSACTION` | t_transaction.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | CASCADE |

```mermaid
erDiagram
  M_ATTRIBUTESET ||--o{ M_ATTRIBUTESETINSTANCE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ A_ASSET : ""
  M_ATTRIBUTESETINSTANCE ||--o{ A_ASSET_ADDITION : ""
  M_ATTRIBUTESETINSTANCE ||--o{ A_ASSET_PRODUCT : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_INVOICELINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_LANDEDCOSTALLOCATION : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_ORDERLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_PROJECTISSUE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_PROJECTISSUEMA : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_RFQLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ DD_ORDERLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ I_ASSET : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_ATTRIBUTEINSTANCE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_BOMPRODUCT : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_COST : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_COSTDETAIL : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_COSTHISTORY : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_COSTQUEUE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_INOUTLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_INOUTLINEMA : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_INVENTORYLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_INVENTORYLINEMA : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_MATCHINV : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_MATCHPO : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_MOVEMENTLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_MOVEMENTLINEMA : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_PRODUCT : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_PRODUCTIONLINE : ""
  M_LOT ||--o{ M_ATTRIBUTESETINSTANCE : ""
```

18 more neighbour(s) not drawn.

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |
| routine | [ProductAttribute](../../../source/logic/productattribute.md) | read |
| routine | `c_invoice_linetax_v` | read |
| routine | `c_invoice_linetax_vt` | read |
| routine | `m_inout_line_v` | read |
| routine | `m_inout_line_vt` | read |
| routine | `m_inout_lineconfirm_v` | read |
| routine | `m_inout_lineconfirm_vt` | read |
| routine | `m_rma_createfrom_v` | read |
| routine | [productAttribute](../../../source/logic/productattribute.md) | read |
| routine | `rv_c_invoiceline` | read |
| routine | `rv_costdetail` | read |
| routine | `rv_dd_orderdetail` | read |
| routine | `rv_inoutdetails` | read |
| routine | `rv_orderdetail` | read |
| routine | `rv_pp_order_receipt_issue` | read |
| routine | `rv_storage` | read |
| routine | `rv_transaction` | read |

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-02-26T15:06 | iD12 | `modify_column` | Description | IDEMPIERE-5859 |
| 2024-02-26T15:06 | iD12 | `modify_column` | Description | IDEMPIERE-5859 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SERNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.M_AttributeSet_ID.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_attributesetinstance.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
