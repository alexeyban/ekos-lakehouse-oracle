---
title: "M_COSTHISTORY"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.db47c3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_COSTHISTORY

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_CostHistory`, access level 3 - Client - Org.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | yes | Product Attribute Set Instance |
| `m_costdetail_id` | Cost Detail | numeric(10,0) | → [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | yes | Cost Detail Information |
| `m_costelement_id` | Cost Element | numeric(10,0) | → [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | yes | Product Cost Element |
| `m_costhistory_id` | Cost History | numeric(10,0) | PK | yes | Movement history for M_Cost |
| `m_costhistory_uu` | Cost History UUID | character varying(36) |  | yes | Cost History UUID |
| `m_costtype_id` | Cost Type | numeric(10,0) | → [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) | yes | Type of Cost (e.g. Current, Plan, Future) |
| `newcamt` | New Accumulated Amt | numeric |  |  | Accumulated Amt after processing of M_CostDetail |
| `newcostprice` | New Cost Price | numeric |  | yes | New current cost price after processing of M_CostDetail |
| `newcqty` | New Accumulated Qty | numeric |  |  | New Accumulated Qty after processing of M_CostDetail |
| `newqty` | New Current Quantity | numeric |  | yes | New current quantity after processing of M_CostDetail |
| `oldcamt` | Old Accumulated Amt | numeric |  |  | Old accumulated amt before the processing of M_CostDetail |
| `oldcostprice` | Old Current Cost Price | numeric |  | yes | Old current cost price before the processing of M_CostDetail |
| `oldcqty` | Old Accumulated Qty | numeric |  |  | Old accumulated qty before the processing of M_CostDetail |
| `oldqty` | Old Current Quantity | numeric |  | yes | Old current quantity before the processing of M_CostDetail |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item; default `NULL::numeric` |

values is given for 1 of 22 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_costhistory.m_costhistory_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_costhistory.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) | m_costhistory.m_costdetail_id → m_costdetail.m_costdetail_id | NO ACTION |
| [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | m_costhistory.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) | m_costhistory.m_costtype_id → m_costtype.m_costtype_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_costhistory.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  M_ATTRIBUTESETINSTANCE ||--o{ M_COSTHISTORY : ""
  M_COSTDETAIL ||--o{ M_COSTHISTORY : ""
  M_COSTELEMENT ||--o{ M_COSTHISTORY : ""
  M_COSTTYPE ||--o{ M_COSTHISTORY : ""
  M_PRODUCT ||--o{ M_COSTHISTORY : ""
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
| routine | `m_costmovement_v` | read |  |  |

## Schema history

39 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-09-03T14:11 | iD12 | `add_column` | BackDateProcessedOn | IDEMPIERE-6203 |
| 2024-09-03T14:11 | iD12 | `add_column` | BackDateProcessedOn | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `add_column` | IsBackDate | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `modify_column` | DateAcct | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `modify_column` | DateAcct | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `modify_column` | DateAcct | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `modify_column` | DateAcct | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `add_column` | IsBackDate | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `add_column` | DateAcct | IDEMPIERE-6203 |
| 2024-08-05T15:48 | iD12 | `add_column` | DateAcct | IDEMPIERE-6203 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-11-30T12:16 | iD10 | `add_constraint` |  | IDEMPIERE-5504 |
| 2022-11-30T12:16 | iD10 | `add_column` | M_Product_ID | IDEMPIERE-5504 |
| 2022-11-30T12:16 | iD10 | `add_constraint` |  | IDEMPIERE-5504 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.BackDateProcessedOn` | unexplained |
| `model_column_missing` | `columns.DateAcct` | unexplained |
| `model_column_missing` | `columns.IsBackDate` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_costhistory.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
