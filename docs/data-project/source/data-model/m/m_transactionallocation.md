---
title: "M_TRANSACTIONALLOCATION"
order: 122
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d726bb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_TRANSACTIONALLOCATION

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_TransactionAllocation`, access level 1 - Org.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `m_transaction_id` | Inventory Transaction | numeric(10,0) | PK → [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) (code) | yes |  | Inventory Transaction |
| `allocationstrategytype` | Allocation Strategy | character(1) | PK | yes | `F` FiFo, `L` LiFo | Allocation Strategy |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes |  | Product, Service, Item |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | yes |  | Product Attribute Set Instance; default `0` |
| `isallocated` | Allocated | character(1) |  | yes | `Y` yes, `N` no | Indicates if the payment has been allocated; default `'N'::bpchar` |
| `qty` | Quantity | numeric |  | yes |  | Quantity; default `0` |
| `ismanual` | Manual | character(1) |  | yes | `Y` yes, `N` no | This is a manual process; default `'N'::bpchar` |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  | Line on Shipment or Receipt document |
| `m_productionline_id` | Production Line | numeric(10,0) | → [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) |  |  | Document Line representing a production |
| `m_inventoryline_id` | Phys.Inventory Line | numeric(10,0) | → [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) |  |  | Unique line in an Inventory document |
| `out_m_transaction_id` | Out Transaction | numeric(10,0) | → [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) |  |  | Outgoing Transaction |
| `out_m_inoutline_id` | Out Shipment Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) (code) |  |  | Outgoing Shipment/Receipt |
| `out_m_productionline_id` | Out Production Line | numeric(10,0) | → [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) (code) |  |  | Outgoing Production Line |
| `out_m_inventoryline_id` | Out Inventory Line | numeric(10,0) | → [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) (code) |  |  | Outgoing Inventory Line |
| `m_transactionallocation_uu` | M_TransactionAllocation_UU | character varying(36) |  |  |  | M_TransactionAllocation_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `m_transactionallocation.m_transactionallocation_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_transactionallocation.m_transactionallocation_isallocated_check` | `isallocated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `m_transactionallocation.m_transactionallocation_ismanual_check` | `ismanual = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_transactionallocation.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_transactionallocation.m_inoutline_id → m_inoutline.m_inoutline_id |
| [M_INVENTORYLINE](../../../source/data-model/m/m_inventoryline.md) | m_transactionallocation.m_inventoryline_id → m_inventoryline.m_inventoryline_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_transactionallocation.m_product_id → m_product.m_product_id |
| [M_PRODUCTIONLINE](../../../source/data-model/m/m_productionline.md) | m_transactionallocation.m_productionline_id → m_productionline.m_productionline_id |
| [M_TRANSACTION](../../../source/data-model/m/m_transaction.md) | m_transactionallocation.out_m_transaction_id → m_transaction.m_transaction_id |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `ALLOCATIONSTRATEGYTYPE` | `F` | FiFo |
| `ALLOCATIONSTRATEGYTYPE` | `L` | LiFo |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

25 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_transactionallocation.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
