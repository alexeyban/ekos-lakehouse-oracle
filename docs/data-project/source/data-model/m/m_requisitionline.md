---
title: "M_REQUISITIONLINE"
order: 98
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.b4cd96
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_REQUISITIONLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_RequisitionLine`, access level 1 - Org.

## Columns

21 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_requisitionline_id` | Requisition Line | numeric(10,0) | PK | yes | Material Requisition Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `line` | Line No | numeric(10,0) |  | yes | Unique line for this document |
| `m_requisition_id` | Requisition | numeric(10,0) | → [M_REQUISITION](../../../source/data-model/m/m_requisition.md) | yes | Material Requisition |
| `qty` | Quantity | numeric |  | yes | Quantity; default `0` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `priceactual` | Unit Price | numeric |  | yes | Actual Price; default `0` |
| `linenetamt` | Line Amount | numeric |  | yes | Line Extended Amount (Quantity * Actual Price) without Freight and Charges; default `0` |
| `c_orderline_id` | Sales Order Line | numeric(10,0) | → [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  | Sales Order Line |
| `m_attributesetinstance_id` | Attribute Set Instance | numeric | → [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  | Product Attribute Set Instance |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  | Additional document charges |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner; default `NULL::numeric` |
| `c_uom_id` | UOM | numeric(10,0) | → [C_UOM](../../../source/data-model/c/c_uom.md) |  | Unit of Measure; default `NULL::numeric` |
| `m_requisitionline_uu` | M_RequisitionLine_UU | character varying(36) |  |  | M_RequisitionLine_UU; default `NULL::character varying` |

values is given for 1 of 21 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `m_requisitionline.m_requisitionline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | m_requisitionline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | m_requisitionline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) | m_requisitionline.c_orderline_id → c_orderline.c_orderline_id | NO ACTION |
| [C_UOM](../../../source/data-model/c/c_uom.md) | m_requisitionline.c_uom_id → c_uom.c_uom_id | NO ACTION |
| [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) | m_requisitionline.m_attributesetinstance_id → m_attributesetinstance.m_attributesetinstance_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_requisitionline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_REQUISITION](../../../source/data-model/m/m_requisition.md) | m_requisitionline.m_requisition_id → m_requisition.m_requisition_id | CASCADE |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [M_DEMANDDETAIL](../../../source/data-model/m/m_demanddetail.md) | m_demanddetail.m_requisitionline_id → m_requisitionline.m_requisitionline_id | CASCADE |
| [PP_MRP](../../../source/data-model/pp/pp_mrp.md) | pp_mrp.m_requisitionline_id → m_requisitionline.m_requisitionline_id | NO ACTION |

```mermaid
erDiagram
  C_BPARTNER ||--o{ M_REQUISITIONLINE : ""
  C_CHARGE ||--o{ M_REQUISITIONLINE : ""
  C_ORDERLINE ||--o{ M_REQUISITIONLINE : ""
  C_UOM ||--o{ M_REQUISITIONLINE : ""
  M_ATTRIBUTESETINSTANCE ||--o{ M_REQUISITIONLINE : ""
  M_PRODUCT ||--o{ M_REQUISITIONLINE : ""
  M_REQUISITION ||--o{ M_REQUISITIONLINE : ""
  M_REQUISITIONLINE ||--o{ M_DEMANDDETAIL : ""
  M_REQUISITIONLINE ||--o{ PP_MRP : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_app, deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| routine | `rv_m_requisition` | read |

## Schema history

22 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_requisitionline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
