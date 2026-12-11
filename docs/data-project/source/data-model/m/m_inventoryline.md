---
title: "M_INVENTORYLINE"
order: 45
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.36aa50
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_INVENTORYLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_InventoryLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_inventoryline_id` | numeric(10,0) | PK | yes | Phys.Inventory Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_inventory_id` | numeric(10,0) |  | yes | Phys.Inventory | [M_INVENTORY](../../../source/data-model/m/m_inventory.md) |  |  |
| `m_locator_id` | numeric(10,0) |  |  | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `line` | numeric(10,0) |  |  | Line No |  |  |  |
| `qtybook` | numeric |  | yes | Quantity book |  |  |  |
| `qtycount` | numeric |  | yes | Quantity count |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `inventorytype` | character(1) |  | yes | Inventory Type |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `qtyinternaluse` | numeric |  |  | Internal Use Qty |  |  |  |
| `reversalline_id` | numeric(10,0) |  |  | Reversal Line | [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  |  |
| `qtycsv` | numeric |  | yes | Qty Csv |  |  |  |
| `m_inventoryline_uu` | character varying(36) |  |  | M_InventoryLine_UU |  |  |  |
| `currentcostprice` | numeric |  |  | Current Cost Price |  |  |  |
| `newcostprice` | numeric |  |  | New Cost Price |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 7 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read, update, delete |  |  |
| routine | `m_transaction_v` | read |  |  |
| routine | `rv_transaction` | read |  |  |

## Schema history

46 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-05-19T18:39 | iD13 | `modify_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2026-05-19T18:39 | iD13 | `add_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2026-05-19T18:39 | iD13 | `add_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2026-05-19T18:39 | iD13 | `add_constraint` |  | IDEMPIERE-7010 |
| 2026-05-19T18:39 | iD13 | `modify_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2026-05-19T18:39 | iD13 | `modify_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2026-05-19T18:39 | iD13 | `add_column` | QtyEntered | IDEMPIERE-7010 |
| 2026-05-19T18:39 | iD13 | `add_constraint` |  | IDEMPIERE-7010 |
| 2026-05-19T18:39 | iD13 | `add_column` | QtyEntered | IDEMPIERE-7010 |
| 2026-05-19T18:39 | iD13 | `modify_column` | C_UOM_ID | IDEMPIERE-7010 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_UOM_ID` | unexplained |
| `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` | unexplained |
| `model_column_missing` | `columns.QtyEntered` | unexplained |

## Notes

<!-- ekos:manual id="table.m_inventoryline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
