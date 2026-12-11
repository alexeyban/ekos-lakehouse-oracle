---
title: "M_TRANSACTIONALLOCATION"
order: 122
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.5e0536
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_TRANSACTIONALLOCATION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_TransactionAllocation`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_transaction_id` | numeric(10,0) | PK | yes | Inventory Transaction | [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) |  |  |
| `allocationstrategytype` | character(1) | PK | yes | Allocation Strategy |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_product_id` | numeric(10,0) |  | yes | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  | yes | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `isallocated` | character(1) |  | yes | Allocated |  |  |  |
| `qty` | numeric |  | yes | Quantity |  |  |  |
| `ismanual` | character(1) |  | yes | Manual |  |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `m_productionline_id` | numeric(10,0) |  |  | Production Line | [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) |  |  |
| `m_inventoryline_id` | numeric(10,0) |  |  | Phys.Inventory Line | [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  |  |
| `out_m_transaction_id` | numeric(10,0) |  |  | Out Transaction | [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) |  |  |
| `out_m_inoutline_id` | numeric(10,0) |  |  | Out Shipment Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `out_m_productionline_id` | numeric(10,0) |  |  | Out Production Line | [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) |  |  |
| `out_m_inventoryline_id` | numeric(10,0) |  |  | Out Inventory Line | [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  |  |
| `m_transactionallocation_uu` | character varying(36) |  |  | M_TransactionAllocation_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `m_transactionallocation.m_transactionallocation_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_transactionallocation.m_transactionallocation_isallocated_check` | `isallocated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_transactionallocation.m_transactionallocation_ismanual_check` | `ismanual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_transactionallocation.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_transactionallocation.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_transactionallocation.m_inventoryline_id → m_inventoryline.m_inventoryline_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_transactionallocation.m_product_id → m_product.m_product_id | NO ACTION |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | m_transactionallocation.m_productionline_id → m_productionline.m_productionline_id | NO ACTION |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transactionallocation.out_m_transaction_id → m_transaction.m_transaction_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_ATTRIBUTESETINSTANCE ||--o{ M_TRANSACTIONALLOCATION : ""
  M_INOUTLINE ||--o{ M_TRANSACTIONALLOCATION : ""
  M_INVENTORYLINE ||--o{ M_TRANSACTIONALLOCATION : ""
  M_PRODUCT ||--o{ M_TRANSACTIONALLOCATION : ""
  M_PRODUCTIONLINE ||--o{ M_TRANSACTIONALLOCATION : ""
  M_TRANSACTION ||--o{ M_TRANSACTIONALLOCATION : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

25 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.m_transactionallocation.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
