---
title: "M_RMALINE"
order: 100
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.473376
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# M_RMALINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_RMALine`, access level 1 - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `m_rmaline_id` | numeric(10,0) | PK | yes | RMA Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `m_rma_id` | numeric(10,0) |  | yes | RMA | [M_RMA](../../../source/data-model/m/m_rma.md) |  |  |
| `m_inoutline_id` | numeric(10,0) |  |  | Shipment/Receipt Line | [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  |  |
| `qty` | numeric |  | yes | Quantity |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `amt` | numeric |  |  | Amount |  |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `linenetamt` | numeric |  |  | Line Amount |  |  |  |
| `qtydelivered` | numeric |  |  | Delivered Quantity |  |  |  |
| `qtyinvoiced` | numeric |  |  | Quantity Invoiced |  |  |  |
| `ref_rmaline_id` | numeric(10,0) |  |  | Referenced RMA Line | [M_RMALINE](../../../source/data-model/m/m_rmaline.md) |  |  |
| `m_rmaline_uu` | character varying(36) |  |  | M_RMALine_UU |  |  |  |
| `c_tax_id` | numeric(10,0) |  | yes | Tax | [C_TAX](../../../source/data-model/c/c_tax.md) |  |  |
| `m_product_id` | numeric(10,0) |  |  | Product | [M_PRODUCT](../../../source/data-model/m/m_product.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | m_rmaline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | m_rmaline.c_tax_id → c_tax.c_tax_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_rmaline.m_inoutline_id → m_inoutline.m_inoutline_id | NO ACTION |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_rmaline.m_product_id → m_product.m_product_id | NO ACTION |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rmaline.m_rma_id → m_rma.m_rma_id | NO ACTION |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | m_rmaline.ref_rmaline_id → m_rmaline.m_rmaline_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoiceline.m_rmaline_id → m_rmaline.m_rmaline_id | NO ACTION |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_inoutline.m_rmaline_id → m_rmaline.m_rmaline_id | NO ACTION |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | m_rmaline.ref_rmaline_id → m_rmaline.m_rmaline_id | NO ACTION |

```mermaid
erDiagram
  C_CHARGE ||--o{ M_RMALINE : ""
  C_TAX ||--o{ M_RMALINE : ""
  M_INOUTLINE ||--o{ M_RMALINE : ""
  M_PRODUCT ||--o{ M_RMALINE : ""
  M_RMA ||--o{ M_RMALINE : ""
  M_RMALINE ||--o{ C_INVOICELINE : ""
  M_RMALINE ||--o{ M_INOUTLINE : ""
  M_RMALINE ||--o{ M_RMALINE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.ui` | read |  |  |
| routine | `c_invoice_candidate_v` | read |  |  |
| routine | `c_invoice_createfrom_v` | read |  |  |
| routine | `m_inout_candidate_v` | read |  |  |
| routine | `m_inout_createfrom_v` | read |  |  |
| routine | `m_inoutlinema_returned` | read |  |  |
| routine | `m_rma_createfrom_v` | read |  |  |

## Schema history

36 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

## Notes

<!-- ekos:manual id="table.m_rmaline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
