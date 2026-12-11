---
title: "M_COSTHISTORY"
order: 20
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8c057a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_COSTHISTORY

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_CostHistory`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `m_attributesetinstance_id` | numeric(10,0) |  | yes | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `m_costdetail_id` | numeric(10,0) |  | yes | Cost Detail | [M_COSTDETAIL](../../../source/data-model/m/m_costdetail.md) |  |  |
| `m_costelement_id` | numeric(10,0) |  | yes | Cost Element | [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) |  |  |
| `m_costhistory_id` | numeric(10,0) | PK | yes | Cost History |  |  |  |
| `m_costhistory_uu` | character varying(36) |  | yes | Cost History UUID |  |  |  |
| `m_costtype_id` | numeric(10,0) |  | yes | Cost Type | [M_COSTTYPE](../../../source/data-model/m/m_costtype.md) |  |  |
| `newcamt` | numeric |  |  | New Accumulated Amt |  |  |  |
| `newcostprice` | numeric |  | yes | New Cost Price |  |  |  |
| `newcqty` | numeric |  |  | New Accumulated Qty |  |  |  |
| `newqty` | numeric |  | yes | New Current Quantity |  |  |  |
| `oldcamt` | numeric |  |  | Old Accumulated Amt |  |  |  |
| `oldcostprice` | numeric |  | yes | Old Current Cost Price |  |  |  |
| `oldcqty` | numeric |  |  | Old Accumulated Qty |  |  |  |
| `oldqty` | numeric |  | yes | Old Current Quantity |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.m_costhistory.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
