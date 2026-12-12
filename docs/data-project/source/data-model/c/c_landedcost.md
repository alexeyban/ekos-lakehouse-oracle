---
title: "C_LANDEDCOST"
order: 105
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.44ff48
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_LANDEDCOST

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_LandedCost`, access level 1 - Org.

## Columns

16 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_landedcost_id` | Landed Cost | numeric(10,0) | PK | yes |  | Landed cost to be allocated to material receipts |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | yes |  | Invoice Detail Line |
| `m_costelement_id` | Cost Element | numeric(10,0) | → [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | yes |  | Product Cost Element |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  | Line on Shipment or Receipt document |
| `m_inout_id` | Shipment/Receipt | numeric(10,0) | → [M_INOUT](../../../source/data-model/m/m_inout.md) |  |  | Material Shipment Document |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  | Product, Service, Item |
| `landedcostdistribution` | Cost Distribution | character(1) |  | yes | `C` Costs, `L` Line, `Q` Quantity, [2 more](#codes) | Landed Cost Distribution |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `c_landedcost_uu` | C_LandedCost_UU | character varying(36) |  |  |  | C_LandedCost_UU; default `NULL::character varying` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_landedcost.c_invoiceline_id → c_invoiceline.c_invoiceline_id | CASCADE |
| [M_COSTELEMENT](../../../source/data-model/m/m_costelement.md) | c_landedcost.m_costelement_id → m_costelement.m_costelement_id | NO ACTION |
| [M_INOUT](../../../source/data-model/m/m_inout.md) | c_landedcost.m_inout_id → m_inout.m_inout_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | c_landedcost.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | c_landedcost.m_product_id → m_product.m_product_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_INVOICELINE ||--o{ C_LANDEDCOST : ""
  M_COSTELEMENT ||--o{ C_LANDEDCOST : ""
  M_INOUT ||--o{ C_LANDEDCOST : ""
  M_INOUTLINE ||--o{ C_LANDEDCOST : ""
  M_PRODUCT ||--o{ C_LANDEDCOST : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `LANDEDCOSTDISTRIBUTION` | `C` | Costs |
| `LANDEDCOSTDISTRIBUTION` | `L` | Line |
| `LANDEDCOSTDISTRIBUTION` | `Q` | Quantity |
| `LANDEDCOSTDISTRIBUTION` | `V` | Volume |
| `LANDEDCOSTDISTRIBUTION` | `W` | Weight |

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |

## Schema history

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2025-08-22T11:29 | iD12 | `add_column` | Qty | IDEMPIERE-6124 |
| 2025-08-22T11:29 | iD12 | `add_column` | Qty | IDEMPIERE-6124 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.Qty` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_landedcost.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
