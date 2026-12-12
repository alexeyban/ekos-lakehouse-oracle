---
title: "C_LANDEDCOSTALLOCATION"
order: 106
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f36415
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_LANDEDCOSTALLOCATION

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_LandedCostAllocation`, access level 1 - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_landedcostallocation_id` | Landed Cost Allocation | numeric(10,0) | PK | yes | Allocation for Land Costs |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | yes | Invoice Detail Line |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) | yes | Product, Service, Item |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric(10,0) | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  | Product Attribute Set Instance |
| `m_costelement_id` | Cost Element | numeric(10,0) | → [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | yes | Product Cost Element |
| `amt` | Amount | numeric |  | yes | Amount; default `0` |
| `qty` | Quantity | numeric |  | yes | Quantity; default `0` |
| `base` | Base | numeric |  | yes | Calculation Base; default `0` |
| `c_landedcostallocation_uu` | C_LandedCostAllocation_UU | character varying(36) |  |  | C_LandedCostAllocation_UU; default `NULL::character varying` |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  | Line on Shipment or Receipt document; default `NULL::numeric` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_landedcostallocation.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | c_landedcostallocation.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | c_landedcostallocation.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | c_landedcostallocation.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_landedcostallocation.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_INVOICELINE ||--o{ C_LANDEDCOSTALLOCATION : ""
  M_ATTRIBUTESETINSTANCE ||--o{ C_LANDEDCOSTALLOCATION : ""
  M_COSTELEMENT ||--o{ C_LANDEDCOSTALLOCATION : ""
  M_INOUTLINE ||--o{ C_LANDEDCOSTALLOCATION : ""
  M_PRODUCT ||--o{ C_LANDEDCOSTALLOCATION : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, delete |  |  |

## Schema history

17 change(s); the latest:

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
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_LANDEDCOSTALLOCATION_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2013-10-31T19:19 | i1.0z | `add_constraint` |  |  |
| 2013-10-31T19:19 | i1.0z | `add_constraint` |  |  |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_landedcostallocation.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
