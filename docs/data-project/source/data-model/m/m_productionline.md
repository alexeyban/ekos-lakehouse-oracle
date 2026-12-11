---
title: "M_PRODUCTIONLINE"
order: 72
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a2f2ec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_PRODUCTIONLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ProductionLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_productionline_id` | numeric(10,0) | PK | yes | Production Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_productionplan_id` | numeric(10,0) |  |  | Production Plan | [M_PRODUCTIONPLAN](../../../source/data-model/m/m_productionplan.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `movementqty` | numeric |  | yes | Movement Quantity |  |  |  |
| `m_locator_id` | numeric(10,0) |  | yes | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `m_productionline_uu` | character varying(36) |  |  | M_ProductionLine_UU |  |  |  |
| `m_production_id` | numeric(10,0) |  |  | Production | [M_PRODUCTION](../../../source/data-model/m/m_production.md) |  |  |
| `plannedqty` | numeric |  |  | Planned Quantity |  |  |  |
| `qtyused` | numeric |  |  | Quantity Used |  |  |  |
| `isendproduct` | character(1) |  |  | End Product |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_productionline.m_productionline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_productionline.m_productionline_isendproduct_check` | `isendproduct = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_productionline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_productionline.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_productionline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTION](../../../source/data-model/m/m_production.md) | m_productionline.m_production_id → m_production.m_production_id | NO ACTION |
| [M_PRODUCTIONPLAN](../../../source/data-model/m/m_productionplan.md) | m_productionline.m_productionplan_id → m_productionplan.m_productionplan_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costdetail.m_productionline_id → m_productionline.m_productionline_id | NO ACTION |
| [M_PRODUCTIONLINEMA](../../../source/data-model/m/m_productionlinema.md) | m_productionlinema.m_productionline_id → m_productionline.m_productionline_id | CASCADE |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transaction.m_productionline_id → m_productionline.m_productionline_id | NO ACTION |
| [M_TRANSACTIONALLOCATION](../../../source/data-model/m/m_transactionallocation.md) | m_transactionallocation.m_productionline_id → m_productionline.m_productionline_id | NO ACTION |
| `T_TRANSACTION` | t_transaction.m_productionline_id → m_productionline.m_productionline_id | CASCADE |

```mermaid
erDiagram
  M_ATTRIBUTESETINSTANCE ||--o{ M_PRODUCTIONLINE : ""
  M_LOCATOR ||--o{ M_PRODUCTIONLINE : ""
  M_PRODUCT ||--o{ M_PRODUCTIONLINE : ""
  M_PRODUCTION ||--o{ M_PRODUCTIONLINE : ""
  M_PRODUCTIONLINE ||--o{ M_COSTDETAIL : ""
  M_PRODUCTIONLINE ||--o{ M_PRODUCTIONLINEMA : ""
  M_PRODUCTIONLINE ||--o{ M_TRANSACTION : ""
  M_PRODUCTIONLINE ||--o{ M_TRANSACTIONALLOCATION : ""
  M_PRODUCTIONLINE ||--o{ T_TRANSACTION : ""
  M_PRODUCTIONPLAN ||--o{ M_PRODUCTIONLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 4 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base.process` | read, delete |  |  |
| component | `org.adempiere.base` | read |  |  |
| routine | `m_transaction_v` | read |  |  |
| routine | [prodqtyordered](../../../source/logic/prodqtyordered.md) | read |  |  |
| routine | [prodqtyreserved](../../../source/logic/prodqtyreserved.md) | read |  |  |
| routine | `rv_transaction` | read |  |  |

## Schema history

28 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |
| `mandatory_but_nullable` | `columns.M_AttributeSetInstance_ID.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.m_productionline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
