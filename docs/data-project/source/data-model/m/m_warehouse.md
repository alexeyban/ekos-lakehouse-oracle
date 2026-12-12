---
title: "M_WAREHOUSE"
order: 123
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.59dea5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_WAREHOUSE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Warehouse`, access level 3 - Client - Org.

## Columns

19 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_warehouse_id` | Warehouse | numeric(10,0) | PK | yes |  | Storage Warehouse and Service Point |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_location_id` | Address | numeric(10,0) | → [C_LOCATION](../../../source/data-model/c/c_location.md) | yes |  | Location or Address |
| `separator` | Element Separator | character(1) |  | yes |  | Element Separator |
| `m_warehousesource_id` | Source Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) |  |  | Optional Warehouse to replenish from |
| `replenishmentclass` | Replenishment Class | character varying(60) |  |  |  | Custom class to calculate Quantity to Order |
| `isintransit` | In Transit | character(1) |  |  | `Y` yes, `N` no | Movement is in transit; default `'N'::bpchar` |
| `isdisallownegativeinv` | Disallow Negative Inventory | character(1) |  | yes | `Y` yes, `N` no | Negative Inventory is not allowed in this warehouse; default `'N'::bpchar` |
| `m_warehouse_uu` | M_Warehouse_UU | character varying(36) |  |  |  | M_Warehouse_UU; default `NULL::character varying` |
| `m_reservelocator_id` | Reservation Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  | Reservation Locator (just for reporting purposes); default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_warehouse.m_warehouse_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_warehouse.m_warehouse_isdisallownegativeinv_check` | `isdisallownegativeinv = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_warehouse.m_warehouse_isintransit_check` | `isintransit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | m_warehouse.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_warehouse.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [C_LOCATION](../../../source/data-model/c/c_location.md) | m_warehouse.c_location_id → c_location.c_location_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_warehouse.m_reservelocator_id → m_locator.m_locator_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_warehouse.m_warehousesource_id → m_warehouse.m_warehouse_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ORGINFO](../../../source/data-model/ad/ad_orginfo.md) | ad_orginfo.dropship_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [C_BP_EDI](../../../source/data-model/c/c_bp_edi.md) | c_bp_edi.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | c_orderline.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [C_POS](../../../source/data-model/c/c_pos.md) | c_pos.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [DD_NETWORKDISTRIBUTIONLINE](../../../source/data-model/dd/dd_networkdistributionline.md) | dd_networkdistributionline.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [DD_ORDER](../../../source/data-model/dd/dd_order.md) | dd_order.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| `I_INVENTORY` | i_inventory.m_warehouse_id → m_warehouse.m_warehouse_id | SET NULL |
| `I_ORDER` | i_order.m_warehouse_id → m_warehouse.m_warehouse_id | SET NULL |
| `I_PRODUCTPLANNING` | i_productplanning.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_EDI](../../../source/data-model/m/m_edi.md) | m_edi.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_FORECASTLINE](../../../source/data-model/m/m_forecastline.md) | m_forecastline.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | m_inout.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventory.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_locator.m_warehouse_id → m_warehouse.m_warehouse_id | CASCADE |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movement.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_PERPETUALINV](../../../source/data-model/m/m_perpetualinv.md) | m_perpetualinv.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_PROMOTIONPRECONDITION](../../../source/data-model/m/m_promotionprecondition.md) | m_promotionprecondition.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_REPLENISH](../../../source/data-model/m/m_replenish.md) | m_replenish.m_warehouse_id → m_warehouse.m_warehouse_id | CASCADE |
| [M_REQUISITION](../../../source/data-model/m/m_requisition.md) | m_requisition.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_SHIPPINGTRANSACTION](../../../source/data-model/m/m_shippingtransaction.md) | m_shippingtransaction.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_STORAGERESERVATION](../../../source/data-model/m/m_storagereservation.md) | m_storagereservation.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| `M_STORAGERESERVATIONLOG` | m_storagereservationlog.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_warehouse.m_warehousesource_id → m_warehouse.m_warehouse_id | NO ACTION |
| [M_WAREHOUSE_ACCT](../../../source/data-model/m/m_warehouse_acct.md) | m_warehouse_acct.m_warehouse_id → m_warehouse.m_warehouse_id | CASCADE |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [PP_ORDER](../../../source/data-model/pp/pp_order.md) | pp_order.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_order_bomline.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [PP_PRODUCT_PLANNING](../../../source/data-model/pp/pp_product_planning.md) | pp_product_planning.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [S_RESOURCE](../../../source/data-model/s/s_resource.md) | s_resource.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [S_TIMEEXPENSE](../../../source/data-model/s/s_timeexpense.md) | s_timeexpense.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| `T_INVENTORYVALUE` | t_inventoryvalue.m_warehouse_id → m_warehouse.m_warehouse_id | CASCADE |
| `T_REPLENISH` | t_replenish.m_warehouse_id → m_warehouse.m_warehouse_id | CASCADE |
| [U_POSTERMINAL](../../../source/data-model/u/u_posterminal.md) | u_posterminal.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |
| [W_STORE](../../../source/data-model/w/w_store.md) | w_store.m_warehouse_id → m_warehouse.m_warehouse_id | NO ACTION |

```mermaid
erDiagram
  AD_CLIENT ||--o{ M_WAREHOUSE : ""
  AD_ORG ||--o{ M_WAREHOUSE : ""
  C_LOCATION ||--o{ M_WAREHOUSE : ""
  M_LOCATOR ||--o{ M_WAREHOUSE : ""
  M_WAREHOUSE ||--o{ AD_ORGINFO : ""
  M_WAREHOUSE ||--o{ C_BP_EDI : ""
  M_WAREHOUSE ||--o{ C_ORDER : ""
  M_WAREHOUSE ||--o{ C_ORDERLINE : ""
  M_WAREHOUSE ||--o{ C_POS : ""
  M_WAREHOUSE ||--o{ C_PROJECT : ""
  M_WAREHOUSE ||--o{ DD_NETWORKDISTRIBUTIONLINE : ""
  M_WAREHOUSE ||--o{ DD_ORDER : ""
  M_WAREHOUSE ||--o{ I_INVENTORY : ""
  M_WAREHOUSE ||--o{ I_ORDER : ""
  M_WAREHOUSE ||--o{ I_PRODUCTPLANNING : ""
  M_WAREHOUSE ||--o{ M_EDI : ""
  M_WAREHOUSE ||--o{ M_FORECASTLINE : ""
  M_WAREHOUSE ||--o{ M_INOUT : ""
  M_WAREHOUSE ||--o{ M_INVENTORY : ""
  M_WAREHOUSE ||--o{ M_LOCATOR : ""
  M_WAREHOUSE ||--o{ M_MOVEMENT : ""
  M_WAREHOUSE ||--o{ M_PERPETUALINV : ""
  M_WAREHOUSE ||--o{ M_PROMOTIONPRECONDITION : ""
  M_WAREHOUSE ||--o{ M_REPLENISH : ""
  M_WAREHOUSE ||--o{ M_REQUISITION : ""
  M_WAREHOUSE ||--o{ M_SHIPPINGTRANSACTION : ""
  M_WAREHOUSE ||--o{ M_STORAGERESERVATION : ""
  M_WAREHOUSE ||--o{ M_STORAGERESERVATIONLOG : ""
  M_WAREHOUSE ||--o{ M_WAREHOUSE : ""
  M_WAREHOUSE ||--o{ M_WAREHOUSE_ACCT : ""
  M_WAREHOUSE ||--o{ PP_COST_COLLECTOR : ""
```

10 more neighbour(s) not drawn.

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base.process` | read, update |
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | `C_ORDER_HEADER_V` | read |
| routine | `C_ORDER_HEADER_VT` | read |
| routine | `M_INOUT_HEADER_V` | read |
| routine | `M_INOUT_HEADER_VT` | read |
| routine | `c_order_header_v` | read |
| routine | `c_order_header_vt` | read |
| routine | `dd_order_header_v` | read |
| routine | `dd_order_header_vt` | read |
| routine | `m_inout_header_v` | read |
| routine | `m_inout_header_vt` | read |
| routine | `m_product_stock_v` | read |
| routine | `m_product_substituterelated_v` | read |
| routine | `m_storage` | read |
| routine | `pp_order_bom_header_v` | read |
| routine | `pp_order_bom_header_vt` | read |
| routine | `pp_order_header_v` | read |
| routine | `pp_order_header_vt` | read |
| routine | `pp_order_workflow_header_v` | read |
| routine | `pp_order_workflow_header_vt` | read |
| routine | `rv_pp_order_receipt_issue` | read |
| routine | `rv_warehouseprice` | read |

## Schema history

36 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-05-16T11:45 | iD12 | `add_column` | IsDisableInventoryPopup | IDEMPIERE-6549 |
| 2025-05-16T11:45 | iD12 | `add_column` | IsDisableInventoryPopup | IDEMPIERE-6549 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.IsDisableInventoryPopup` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_warehouse.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
