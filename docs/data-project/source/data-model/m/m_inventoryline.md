---
title: "M_INVENTORYLINE"
order: 45
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.9f617e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_INVENTORYLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_InventoryLine`, access level 1 - Org.

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_inventoryline_id` | Phys.Inventory Line | numeric(10,0) | PK | yes |  | Unique line in an Inventory document |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `m_inventory_id` | Phys.Inventory | numeric(10,0) | → [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | yes |  | Parameters for a Physical Inventory |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  | Warehouse Locator |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `line` | Line No | numeric(10,0) |  |  |  | Unique line for this document |
| `qtybook` | Quantity book | numeric |  | yes |  | Book Quantity; default `0` |
| `qtycount` | Quantity count | numeric |  | yes |  | Counted Quantity; default `0` |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance; default `0` |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `inventorytype` | Inventory Type | character(1) |  | yes | `C` Charge Account, `D` Inventory Difference | Type of inventory difference; default `'D'::bpchar` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `qtyinternaluse` | Internal Use Qty | numeric |  |  |  | Internal Use Quantity removed from Inventory |
| `reversalline_id` | Reversal Line | numeric(10,0) | → [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  |  | Use to keep the reversal line ID for reversing costing purpose |
| `qtycsv` | Qty Csv | numeric |  | yes |  | Qty Csv; default `0` |
| `m_inventoryline_uu` | M_InventoryLine_UU | character varying(36) |  |  |  | M_InventoryLine_UU; default `NULL::character varying` |
| `currentcostprice` | Current Cost Price | numeric |  |  |  | The currently used cost price; default `(0)::numeric` |
| `newcostprice` | New Cost Price | numeric |  |  |  | New current cost price after processing of M_CostDetail; default `(0)::numeric` |

## Check constraints

| name | expression |
|---|---|
| `m_inventoryline.m_inventoryline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | m_inventoryline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_inventoryline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INVENTORY](../../../source/data-model/m/m_inventory.md) | m_inventoryline.m_inventory_id → m_inventory.m_inventory_id | CASCADE |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_inventoryline.reversalline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_inventoryline.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_inventoryline.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_INVENTORY` | i_inventory.m_costingline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.m_inventoryline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_INOUTLINECONFIRM](../../../source/data-model/m/m_inoutlineconfirm.md) | m_inoutlineconfirm.m_inventoryline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_inventoryline.reversalline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_INVENTORYLINEMA](../../../source/data-model/m/m_inventorylinema.md) | m_inventorylinema.m_inventoryline_id → m_inventoryline.m_inventoryline_id | CASCADE |
| [M_MOVEMENTLINECONFIRM](../../../source/data-model/m/m_movementlineconfirm.md) | m_movementlineconfirm.m_inventoryline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.m_inventoryline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_TRANSACTIONALLOCATION](../../../source/data-model/m/m_transactionallocation.md) | m_transactionallocation.m_inventoryline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| `T_TRANSACTION` | t_transaction.m_inventoryline_id → m_inventoryline.m_inventoryline_id | CASCADE |

```mermaid
erDiagram
  C_CHARGE ||--o{ M_INVENTORYLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_INVENTORYLINE : ""
  M_INVENTORY ||--o{ M_INVENTORYLINE : ""
  M_INVENTORYLINE ||--o{ I_INVENTORY : ""
  M_INVENTORYLINE ||--o{ M_COSTDETAIL : ""
  M_INVENTORYLINE ||--o{ M_INOUTLINECONFIRM : ""
  M_INVENTORYLINE ||--o{ M_INVENTORYLINE : ""
  M_INVENTORYLINE ||--o{ M_INVENTORYLINEMA : ""
  M_INVENTORYLINE ||--o{ M_MOVEMENTLINECONFIRM : ""
  M_INVENTORYLINE ||--o{ M_TRANSACTION : ""
  M_INVENTORYLINE ||--o{ M_TRANSACTIONALLOCATION : ""
  M_INVENTORYLINE ||--o{ T_TRANSACTION : ""
  M_LOCATOR ||--o{ M_INVENTORYLINE : ""
  M_PRODUCT ||--o{ M_INVENTORYLINE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `INVENTORYTYPE` | `C` | Charge Account |
| `INVENTORYTYPE` | `D` | Inventory Difference |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 7 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read, update, delete |
| routine | `m_transaction_v` | read |
| routine | `rv_transaction` | read |

## Schema history

46 change(s); the latest:

release: iD13 (all 15 rows).

| applied | operation | column | tickets |
|---|---|---|---|
| 2026-05-19T18:39 | `modify_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2026-05-19T18:39 | `add_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2026-05-19T18:39 | `add_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2026-05-19T18:39 | `add_constraint` |  | IDEMPIERE-7010 |
| 2026-05-19T18:39 | `modify_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2026-05-19T18:39 | `modify_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2026-05-19T18:39 | `add_column` | QtyEntered | IDEMPIERE-7010 |
| 2026-05-19T18:39 | `add_constraint` |  | IDEMPIERE-7010 |
| 2026-05-19T18:39 | `add_column` | QtyEntered | IDEMPIERE-7010 |
| 2026-05-19T18:39 | `modify_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2024-05-14T13:59 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | `add_constraint` |  | IDEMPIERE-5598 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_UOM_ID` | unexplained |
| `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` | unexplained |
| `model_column_missing` | `columns.QtyEntered` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_inventoryline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
