---
title: "M_LOCATOR"
order: 47
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a44cf1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_LOCATOR

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Locator`, access level 7 - System - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_locator_id` | Locator | numeric(10,0) | PK | yes |  | Warehouse Locator |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `value` | Search Key | character varying(40) |  | yes |  | Search key for the record in the format required - must be unique |
| `m_warehouse_id` | Warehouse | numeric(10,0) | → [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | yes |  | Storage Warehouse and Service Point |
| `priorityno` | Relative Priority | numeric(10,0) |  | yes |  | Where inventory should be picked from first |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `x` | Aisle (X) | character varying(60) |  |  |  | X dimension, e.g., Aisle |
| `y` | Bin (Y) | character varying(60) |  |  |  | Y dimension, e.g., Bin |
| `z` | Level (Z) | character varying(60) |  |  |  | Z dimension, e.g., Level |
| `m_locator_uu` | M_Locator_UU | character varying(36) |  |  |  | M_Locator_UU; default `NULL::character varying` |
| `m_locatortype_id` | Locator Type | numeric(10,0) | → [M_LOCATORTYPE](../../../source/data-model/m/m_locatortype.md) |  |  | Locator Type; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_locator.m_locator_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | m_locator.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | m_locator.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [M_LOCATORTYPE](../../../source/data-model/m/m_locatortype.md) | m_locator.m_locatortype_id → m_locatortype.m_locatortype_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_locator.m_warehouse_id → m_warehouse.m_warehouse_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET](../../../source/data-model/a/a_asset.md) | a_asset.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) | a_asset_addition.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [A_ASSET_PRODUCT](../../../source/data-model/a/a_asset_product.md) | a_asset_product.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | c_projectissue.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | dd_orderline.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [FACT_ACCT](../../../source/data-model/fact/fact_acct.md) | fact_acct.m_locator_id → m_locator.m_locator_id | NO ACTION |
| `I_ASSET` | i_asset.m_locator_id → m_locator.m_locator_id | NO ACTION |
| `I_FIXEDASSET` | i_fixedasset.m_locator_id → m_locator.m_locator_id | NO ACTION |
| `I_INVENTORY` | i_inventory.m_locator_id → m_locator.m_locator_id | SET NULL |
| `I_MOVEMENT` | i_movement.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_inventoryline.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_movementline.m_locatorto_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_product.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_production.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | m_productionline.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCTIONPLAN](../../../source/data-model/m/m_productionplan.md) | m_productionplan.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_REPLENISH](../../../source/data-model/m/m_replenish.md) | m_replenish.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_STORAGEONHAND](../../../source/data-model/m/m_storageonhand.md) | m_storageonhand.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_WAREHOUSE](../../../source/data-model/m/m_warehouse.md) | m_warehouse.m_reservelocator_id → m_locator.m_locator_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | pp_cost_collector.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) | pp_order_bomline.m_locator_id → m_locator.m_locator_id | NO ACTION |
| `T_TRANSACTION` | t_transaction.m_locator_id → m_locator.m_locator_id | CASCADE |

```mermaid
erDiagram
  AD_CLIENT ||--o{ M_LOCATOR : ""
  AD_ORG ||--o{ M_LOCATOR : ""
  M_LOCATOR ||--o{ A_ASSET : ""
  M_LOCATOR ||--o{ A_ASSET_ADDITION : ""
  M_LOCATOR ||--o{ A_ASSET_PRODUCT : ""
  M_LOCATOR ||--o{ C_PROJECTISSUE : ""
  M_LOCATOR ||--o{ DD_ORDERLINE : ""
  M_LOCATOR ||--o{ FACT_ACCT : ""
  M_LOCATOR ||--o{ I_ASSET : ""
  M_LOCATOR ||--o{ I_FIXEDASSET : ""
  M_LOCATOR ||--o{ I_INVENTORY : ""
  M_LOCATOR ||--o{ I_MOVEMENT : ""
  M_LOCATOR ||--o{ M_INOUTLINE : ""
  M_LOCATOR ||--o{ M_INVENTORYLINE : ""
  M_LOCATOR ||--o{ M_MOVEMENTLINE : ""
  M_LOCATOR ||--o{ M_PRODUCT : ""
  M_LOCATOR ||--o{ M_PRODUCTION : ""
  M_LOCATOR ||--o{ M_PRODUCTIONLINE : ""
  M_LOCATOR ||--o{ M_PRODUCTIONPLAN : ""
  M_LOCATOR ||--o{ M_REPLENISH : ""
  M_LOCATOR ||--o{ M_STORAGEONHAND : ""
  M_LOCATOR ||--o{ M_TRANSACTION : ""
  M_LOCATOR ||--o{ M_WAREHOUSE : ""
  M_LOCATOR ||--o{ PP_COST_COLLECTOR : ""
  M_LOCATOR ||--o{ PP_ORDER_BOMLINE : ""
  M_LOCATOR ||--o{ T_TRANSACTION : ""
  M_LOCATORTYPE ||--o{ M_LOCATOR : ""
  M_WAREHOUSE ||--o{ M_LOCATOR : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base.process` | read, update |
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.ui` | read |
| component | `org.adempiere.ui.zk` | read |
| routine | [BOMQTYONHAND](../../../source/logic/bomqtyonhand.md) | read |
| routine | [BOMQTYONHANDFORRESERVATION](../../../source/logic/bomqtyonhandforreservation.md) | read |
| routine | [BOMQTYORDERED](../../../source/logic/bomqtyordered.md) | read |
| routine | [BOMQTYRESERVED](../../../source/logic/bomqtyreserved.md) | read |
| routine | [BOMQtyOnHand](../../../source/logic/bomqtyonhand.md) | read |
| routine | [BOMQtyOnHandForReservation](../../../source/logic/bomqtyonhandforreservation.md) | read |
| routine | [Bomqtyonhand](../../../source/logic/bomqtyonhand.md) | read |
| routine | [BomqtyonhandASI](../../../source/logic/bomqtyonhandasi.md) | read |
| routine | [Bomqtyordered](../../../source/logic/bomqtyordered.md) | read |
| routine | [BomqtyorderedASI](../../../source/logic/bomqtyorderedasi.md) | read |
| routine | [Bomqtyreserved](../../../source/logic/bomqtyreserved.md) | read |
| routine | [BomqtyreservedASI](../../../source/logic/bomqtyreservedasi.md) | read |
| routine | [bomqtyonhand](../../../source/logic/bomqtyonhand.md) | read |
| routine | [bomqtyordered](../../../source/logic/bomqtyordered.md) | read |
| routine | [bomqtyreserved](../../../source/logic/bomqtyreserved.md) | read |
| routine | `m_inout_line_v` | read |
| routine | `m_inout_line_vt` | read |
| routine | `m_inout_lineconfirm_v` | read |
| routine | `m_inout_lineconfirm_vt` | read |
| routine | `m_product_stock_v` | read |
| routine | `m_product_substituterelated_v` | read |
| routine | [prodqtyordered](../../../source/logic/prodqtyordered.md) | read |
| routine | [prodqtyreserved](../../../source/logic/prodqtyreserved.md) | read |
| routine | `rv_inoutdetails` | read |
| routine | `rv_m_transaction_sum` | read |
| routine | `rv_pp_order_storage` | read |
| routine | `rv_storage` | read |
| routine | `rv_storage_per_product` | read |
| routine | `rv_transaction` | read |

## Schema history

30 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | Y | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.X.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.Y.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.Z.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_locator.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
