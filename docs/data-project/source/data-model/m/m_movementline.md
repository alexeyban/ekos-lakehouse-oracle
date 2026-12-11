---
title: "M_MOVEMENTLINE"
order: 56
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.1afc10
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_MOVEMENTLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_MovementLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_movementline_id` | numeric(10,0) | PK | yes | Move Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_movement_id` | numeric(10,0) |  | yes | Inventory Move | [M_MOVEMENT](../../../source/data-model/m/m_movement.md) |  |  |
| `m_locator_id` | numeric(10,0) |  | yes | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `m_locatorto_id` | numeric(10,0) |  | yes | Locator To | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `line` | numeric(10,0) |  |  | Line No |  |  |  |
| `movementqty` | numeric |  | yes | Movement Quantity |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `confirmedqty` | numeric |  |  | Confirmed Quantity |  |  |  |
| `scrappedqty` | numeric |  |  | Scrapped Quantity |  |  |  |
| `targetqty` | numeric |  |  | Target Quantity |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `m_attributesetinstanceto_id` | numeric(10,0) |  |  | Attribute Set Instance To | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `dd_orderline_id` | numeric(10,0) |  |  | Distribution Order Line | [DD_ORDERLINE](../../../source/data-model/dd/dd_orderline.md) |  |  |
| `reversalline_id` | numeric(10,0) |  |  | Reversal Line | [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) |  |  |
| `m_movementline_uu` | character varying(36) |  |  | M_MovementLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| routine | `m_movement_candidate_v` | read |  |  |
| routine | `m_movementlinema_v` | read |  |  |
| routine | `m_movementlinema_vt` | read |  |  |
| routine | `m_transaction_v` | read |  |  |
| routine | `rv_transaction` | read |  |  |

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

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `model_column_missing` | `columns.C_UOM_ID` | unexplained |
| `mandatory_but_nullable` | `columns.Line.nullable` | unexplained |
| `model_column_missing` | `columns.QtyEntered` | unexplained |
| `mandatory_but_nullable` | `columns.TargetQty.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.m_movementline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
