---
title: "M_TRANSACTION"
order: 121
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.84c8c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_TRANSACTION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Transaction`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_transaction_id` | numeric(10,0) | PK | yes | Inventory Transaction |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `movementtype` | character(2) |  | yes | Movement Type |  |  |  |
| `m_locator_id` | numeric(10,0) |  | yes | Locator | [M_LOCATOR](../../../source/data-model/m/m_locator.md) |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `movementdate` | timestamp without time zone |  | yes | Movement Date |  |  |  |
| `movementqty` | numeric |  | yes | Movement Quantity |  |  |  |
| `m_inventoryline_id` | numeric(10,0) |  |  | Phys.Inventory Line | [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  |  |
| `m_movementline_id` | numeric(10,0) |  |  | Move Line | [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `m_productionline_id` | numeric(10,0) |  |  | Production Line | [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) |  |  |
| `c_projectissue_id` | numeric(10,0) |  |  | Project Issue | [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  | yes | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `pp_cost_collector_id` | numeric(10,0) |  |  | Manufacturing Cost Collector | [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) |  |  |
| `m_transaction_uu` | character varying(36) |  |  | M_Transaction_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_transaction.m_transaction_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | m_transaction.c_projectissue_id → c_projectissue.c_projectissue_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_transaction.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_transaction.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_transaction.m_inventoryline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_transaction.m_locator_id → m_locator.m_locator_id | NO ACTION |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_transaction.m_movementline_id → m_movementline.m_movementline_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_transaction.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | m_transaction.m_productionline_id → m_productionline.m_productionline_id | NO ACTION |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | m_transaction.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_TRANSACTIONALLOCATION](../../../source/data-model/m/m_transactionallocation.md) | m_transactionallocation.out_m_transaction_id → m_transaction.m_transaction_id | NO ACTION |
| `T_TRANSACTION` | t_transaction.m_transaction_id → m_transaction.m_transaction_id | CASCADE |

```mermaid
erDiagram
  C_PROJECTISSUE ||--o{ M_TRANSACTION : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_TRANSACTION : ""
  M_INOUTLINE ||--o{ M_TRANSACTION : ""
  M_INVENTORYLINE ||--o{ M_TRANSACTION : ""
  M_LOCATOR ||--o{ M_TRANSACTION : ""
  M_MOVEMENTLINE ||--o{ M_TRANSACTION : ""
  M_PRODUCT ||--o{ M_TRANSACTION : ""
  M_PRODUCTIONLINE ||--o{ M_TRANSACTION : ""
  M_TRANSACTION ||--o{ M_TRANSACTIONALLOCATION : ""
  M_TRANSACTION ||--o{ T_TRANSACTION : ""
  PP_COST_COLLECTOR ||--o{ M_TRANSACTION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `m_transaction_v` | read |  |  |
| routine | `rv_m_transaction` | read |  |  |
| routine | `rv_m_transaction_sum` | read |  |  |
| routine | `rv_pp_order_transactions` | read |  |  |
| routine | `rv_transaction` | read |  |  |

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.m_transaction.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
