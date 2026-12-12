---
title: "M_MOVEMENTLINE"
order: 56
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.04c8b6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_MOVEMENTLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_MovementLine`, access level 1 - Org.

## Columns

24 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_movementline_id` | Move Line | numeric(10,0) | PK | yes | Inventory Move document Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_movement_id` | Inventory Move | numeric(10,0) | → [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | yes | Movement of Inventory |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) (code) | yes | Warehouse Locator |
| `m_locatorto_id` | Locator To | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) | yes | Location inventory is moved to |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `line` | Line No | numeric(10,0) |  |  | Unique line for this document |
| `movementqty` | Movement Quantity | numeric |  | yes | Quantity of a product moved.; default `0` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) (code) |  | Product Attribute Set Instance |
| `confirmedqty` | Confirmed Quantity | numeric |  |  | Confirmation of a received quantity; default `0` |
| `scrappedqty` | Scrapped Quantity | numeric |  |  | The Quantity scrapped due to QA issues; default `0` |
| `targetqty` | Target Quantity | numeric |  |  | Target Movement Quantity; default `0` |
| `processed` | Processed | character(1) |  | yes | The document has been processed; default `'N'::bpchar` |
| `m_attributesetinstanceto_id` | Attribute Set Instance To | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  | Target Product Attribute Set Instance |
| `dd_orderline_id` | Distribution Order Line | numeric(10,0) | → [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) |  | Distribution Order Line |
| `reversalline_id` | Reversal Line | numeric(10,0) | → [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) |  | Use to keep the reversal line ID for reversing costing purpose |
| `m_movementline_uu` | M_MovementLine_UU | character varying(36) |  |  | M_MovementLine_UU; default `NULL::character varying` |

values is given for 2 of 24 rows only: `isactive` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_movementline.m_movementline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) | m_movementline.dd_orderline_id → dd_orderline.dd_orderline_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_movementline.m_attributesetinstanceto_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_movementline.m_locatorto_id → m_locator.m_locator_id | NO ACTION |
| [M_MOVEMENT](../../../source/data-model/m/m_movement.md) | m_movementline.m_movement_id → m_movement.m_movement_id | CASCADE |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_movementline.reversalline_id → m_movementline.m_movementline_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_movementline.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_MOVEMENT` | i_movement.m_movementline_id → m_movementline.m_movementline_id | NO ACTION |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.m_movementline_id → m_movementline.m_movementline_id | NO ACTION |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_movementline.reversalline_id → m_movementline.m_movementline_id | NO ACTION |
| [M_MOVEMENTLINECONFIRM](../../../source/data-model/m/m_movementlineconfirm.md) | m_movementlineconfirm.m_movementline_id → m_movementline.m_movementline_id | CASCADE |
| [M_MOVEMENTLINEMA](../../../source/data-model/m/m_movementlinema.md) | m_movementlinema.m_movementline_id → m_movementline.m_movementline_id | CASCADE |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.m_movementline_id → m_movementline.m_movementline_id | NO ACTION |
| `T_TRANSACTION` | t_transaction.m_movementline_id → m_movementline.m_movementline_id | CASCADE |

```mermaid
erDiagram
  DD_ORDERLINE ||--o{ M_MOVEMENTLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_MOVEMENTLINE : ""
  M_LOCATOR ||--o{ M_MOVEMENTLINE : ""
  M_MOVEMENT ||--o{ M_MOVEMENTLINE : ""
  M_MOVEMENTLINE ||--o{ I_MOVEMENT : ""
  M_MOVEMENTLINE ||--o{ M_COSTDETAIL : ""
  M_MOVEMENTLINE ||--o{ M_MOVEMENTLINE : ""
  M_MOVEMENTLINE ||--o{ M_MOVEMENTLINECONFIRM : ""
  M_MOVEMENTLINE ||--o{ M_MOVEMENTLINEMA : ""
  M_MOVEMENTLINE ||--o{ M_TRANSACTION : ""
  M_MOVEMENTLINE ||--o{ T_TRANSACTION : ""
  M_PRODUCT ||--o{ M_MOVEMENTLINE : ""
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
| component | `org.adempiere.base` | read, update |
| routine | `m_movement_candidate_v` | read |
| routine | `m_movementlinema_v` | read |
| routine | `m_movementlinema_vt` | read |
| routine | `m_transaction_v` | read |
| routine | `rv_transaction` | read |

## Schema history

42 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-01-09T18:01 | iD12 | `add_column` | QtyEntered | IDEMPIERE-4925 |
| 2025-01-09T18:01 | iD12 | `add_column` | C_UOM_ID | IDEMPIERE-4925 |
| 2025-01-09T18:01 | iD12 | `add_constraint` |  | IDEMPIERE-4925 |
| 2025-01-09T18:01 | iD12 | `add_constraint` |  | IDEMPIERE-4925 |
| 2025-01-09T18:01 | iD12 | `add_column` | QtyEntered | IDEMPIERE-4925 |
| 2025-01-09T18:01 | iD12 | `modify_column` | C_UOM_ID | IDEMPIERE-4925 |
| 2025-01-09T18:01 | iD12 | `modify_column` | C_UOM_ID | IDEMPIERE-4925 |
| 2025-01-09T18:01 | iD12 | `modify_column` | C_UOM_ID | IDEMPIERE-4925 |
| 2025-01-09T18:01 | iD12 | `add_column` | C_UOM_ID | IDEMPIERE-4925 |
| 2025-01-09T18:01 | iD12 | `modify_column` | C_UOM_ID | IDEMPIERE-4925 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |

## Open conflicts

explanation: unexplained (all 6 rows).

| type | attribute |
|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` |
| `model_column_missing` | `columns.C_Department_ID` |
| `model_column_missing` | `columns.C_UOM_ID` |
| `mandatory_but_nullable` | `columns.Line.nullable` |
| `model_column_missing` | `columns.QtyEntered` |
| `mandatory_but_nullable` | `columns.TargetQty.nullable` |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_movementline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
