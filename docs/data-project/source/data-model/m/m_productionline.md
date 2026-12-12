---
title: "M_PRODUCTIONLINE"
order: 72
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2be296
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_PRODUCTIONLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_ProductionLine`, access level 1 - Org.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_productionline_id` | Production Line | numeric(10,0) | PK | yes |  | Document Line representing a production |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `m_productionplan_id` | Production Plan | numeric(10,0) | → [M_PRODUCTIONPLAN](../../../source/data-model/m/m_productionplan.md) |  |  | Plan for how a product is produced |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `movementqty` | Movement Quantity | numeric |  | yes |  | Quantity of a product moved.; default `0` |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) | yes |  | Warehouse Locator |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  | Product Attribute Set Instance; default `0` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `m_productionline_uu` | M_ProductionLine_UU | character varying(36) |  |  |  | M_ProductionLine_UU; default `NULL::character varying` |
| `m_production_id` | Production | numeric(10,0) | → [M_PRODUCTION](../../../source/data-model/m/m_production.md) |  |  | Plan for producing a product |
| `plannedqty` | Planned Quantity | numeric |  |  |  | Planned quantity for this project |
| `qtyused` | Quantity Used | numeric |  |  |  | Quantity Used |
| `isendproduct` | End Product | character(1) |  |  | `Y` yes, `N` no | End Product of production; default `NULL::bpchar` |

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base.process` | read, delete |
| component | `org.adempiere.base` | read |
| routine | `m_transaction_v` | read |
| routine | [prodqtyordered](../../../source/logic/prodqtyordered.md) | read |
| routine | [prodqtyreserved](../../../source/logic/prodqtyreserved.md) | read |
| routine | `rv_transaction` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_productionline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
