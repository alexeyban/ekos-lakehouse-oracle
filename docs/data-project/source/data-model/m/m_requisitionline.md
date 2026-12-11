---
title: "M_REQUISITIONLINE"
order: 98
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.ba19ce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_REQUISITIONLINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_RequisitionLine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_requisitionline_id` | numeric(10,0) | PK | yes | Requisition Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `m_requisition_id` | numeric(10,0) |  | yes | Requisition | [M_REQUISITION](../../../source/data-model/m/m_requisition.md) |  |  |
| `qty` | numeric |  | yes | Quantity |  |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `priceactual` | numeric |  | yes | Unit Price |  |  |  |
| `linenetamt` | numeric |  | yes | Line Amount |  |  |  |
| `c_orderline_id` | numeric(10,0) |  |  | Sales Order Line | [C_ORDERLINE](../../../source/data-model/c/c_orderline.md) |  |  |
| `m_attributesetinstance_id` | numeric |  |  | Attribute Set Instance | [M_ATTRIBUTESETINSTANCE](../../../source/data-model/m/m_attributesetinstance.md) |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_uom_id` | numeric(10,0) |  |  | UOM | [C_UOM](../../../source/data-model/c/c_uom.md) |  |  |
| `m_requisitionline_uu` | character varying(36) |  |  | M_RequisitionLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `rv_m_requisition` | read |  |  |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |

## Notes

<!-- ekos:manual id="table.m_requisitionline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
