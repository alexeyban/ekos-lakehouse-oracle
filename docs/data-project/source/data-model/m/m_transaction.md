---
title: "M_TRANSACTION"
order: 121
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.330b96
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_TRANSACTION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_Transaction`, access level 1 - Org.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_transaction_id` | Inventory Transaction | numeric(10,0) | PK | yes | Inventory Transaction |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `movementtype` | Movement Type | character(2) |  | yes | Method of moving the inventory |
| `m_locator_id` | Locator | numeric(10,0) | → [M_LOCATOR](../../../source/data-model/m/m_locator.md) | yes | Warehouse Locator |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `movementdate` | Movement Date | timestamp without time zone |  | yes | Date a product was moved in or out of inventory |
| `movementqty` | Movement Quantity | numeric |  | yes | Quantity of a product moved.; default `0` |
| `m_inventoryline_id` | Phys.Inventory Line | numeric(10,0) | → [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  | Unique line in an Inventory document |
| `m_movementline_id` | Move Line | numeric(10,0) | → [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) |  | Inventory Move document Line |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  | Line on Shipment or Receipt document |
| `m_productionline_id` | Production Line | numeric(10,0) | → [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) |  | Document Line representing a production |
| `c_projectissue_id` | Project Issue | numeric(10,0) | → [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) |  | Project Issues (Material, Labor) |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | yes | Product Attribute Set Instance; default `0` |
| `pp_cost_collector_id` | Manufacturing Cost Collector | numeric(10,0) | → [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) |  | Manufacturing Cost Collector |
| `m_transaction_uu` | M_Transaction_UU | character varying(36) |  |  | M_Transaction_UU; default `NULL::character varying` |

values is given for 2 of 21 rows only: `isactive` (`Y` yes, `N` no); `movementtype` (`C+` Customer Returns, `C-` Customer Shipment, `I+` Inventory In, [9 more](#codes)).

## Check constraints

| name | expression |
|---|---|
| `m_transaction.m_transaction_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 9 rows).

| table | columns |
|---|---|
| [C_PROJECTISSUE](../../../source/data-model/c/c_projectissue.md) | m_transaction.c_projectissue_id → c_projectissue.c_projectissue_id |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_transaction.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_transaction.m_inoutline_id → m_inoutline.m_inoutline_id |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_transaction.m_inventoryline_id → m_inventoryline.m_inventoryline_id |
| [M_LOCATOR](../../../source/data-model/m/m_locator.md) | m_transaction.m_locator_id → m_locator.m_locator_id |
| [M_MOVEMENTLINE](../../../source/data-model/m/m_movementline.md) | m_transaction.m_movementline_id → m_movementline.m_movementline_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_transaction.m_product_id → m_product.m_product_id |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | m_transaction.m_productionline_id → m_productionline.m_productionline_id |
| [PP_COST_COLLECTOR](../../../source/data-model/pp/pp_cost_collector.md) | m_transaction.pp_cost_collector_id → pp_cost_collector.pp_cost_collector_id |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `MOVEMENTTYPE` | `C+` | Customer Returns |
| `MOVEMENTTYPE` | `C-` | Customer Shipment |
| `MOVEMENTTYPE` | `I+` | Inventory In |
| `MOVEMENTTYPE` | `I-` | Inventory Out |
| `MOVEMENTTYPE` | `M+` | Movement To |
| `MOVEMENTTYPE` | `M-` | Movement From |
| `MOVEMENTTYPE` | `P+` | Production + |
| `MOVEMENTTYPE` | `P-` | Production - |
| `MOVEMENTTYPE` | `V+` | Vendor Receipts |
| `MOVEMENTTYPE` | `V-` | Vendor Returns |
| `MOVEMENTTYPE` | `W+` | Work Order + |
| `MOVEMENTTYPE` | `W-` | Work Order - |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

declared: read (all 7 rows).

| actor | name |
|---|---|
| component | `org.adempiere.base` |
| component | `org.adempiere.base.process` |
| routine | `m_transaction_v` |
| routine | `rv_m_transaction` |
| routine | `rv_m_transaction_sum` |
| routine | `rv_pp_order_transactions` |
| routine | `rv_transaction` |

## Schema history

23 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_transaction.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
