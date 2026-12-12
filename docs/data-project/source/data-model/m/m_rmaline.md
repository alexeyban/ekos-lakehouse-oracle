---
title: "M_RMALINE"
order: 100
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.65aae0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# M_RMALINE

Area [M](../../../source/data-model/m/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_M_RMALine`, access level 1 - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `m_rmaline_id` | RMA Line | numeric(10,0) | PK | yes | Return Material Authorization Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `m_rma_id` | RMA | numeric(10,0) | → [M_RMA](../../../source/data-model/m/m_rma.md) | yes | Return Material Authorization |
| `m_inoutline_id` | Shipment/Receipt Line | numeric(10,0) | → [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) |  | Line on Shipment or Receipt document |
| `qty` | Quantity | numeric |  | yes | Quantity; default `0` |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `processed` | Processed | character(1) |  | yes | The document has been processed; default `'N'::bpchar` |
| `amt` | Amount | numeric |  |  | Amount |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  | Additional document charges |
| `line` | Line No | numeric(10,0) |  | yes | Unique line for this document; default `0` |
| `linenetamt` | Line Amount | numeric |  |  | Line Extended Amount (Quantity * Actual Price) without Freight and Charges |
| `qtydelivered` | Delivered Quantity | numeric |  |  | Delivered Quantity |
| `qtyinvoiced` | Quantity Invoiced | numeric |  |  | Invoiced Quantity |
| `ref_rmaline_id` | Referenced RMA Line | numeric(10,0) | → [M_RMALINE](../../../source/data-model/m/m_rmaline.md) |  | Referenced RMA Line; default `NULL::numeric` |
| `m_rmaline_uu` | M_RMALine_UU | character varying(36) |  |  | M_RMALine_UU; default `NULL::character varying` |
| `c_tax_id` | Tax | numeric(10,0) | → [C_TAX](../../../source/data-model/c/c_tax.md) | yes | Tax identifier; default `NULL::numeric` |
| `m_product_id` | Product | numeric(10,0) | → [M_PRODUCT](../../../source/data-model/m/m_product.md) |  | Product, Service, Item; default `NULL::numeric` |

values is given for 2 of 23 rows only: `isactive` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

## Keys and references

**Declared — references**

on delete: NO ACTION (all 6 rows).

| table | columns |
|---|---|
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | m_rmaline.c_charge_id → c_charge.c_charge_id |
| [C_TAX](../../../source/data-model/c/c_tax.md) | m_rmaline.c_tax_id → c_tax.c_tax_id |
| [M_INOUTLINE](../../../source/data-model/m/m_inoutline.md) | m_rmaline.m_inoutline_id → m_inoutline.m_inoutline_id |
| [M_PRODUCT](../../../source/data-model/m/m_product.md) | m_rmaline.m_product_id → m_product.m_product_id |
| [M_RMA](../../../source/data-model/m/m_rma.md) | m_rmaline.m_rma_id → m_rma.m_rma_id |
| [M_RMALINE](../../../source/data-model/m/m_rmaline.md) | m_rmaline.ref_rmaline_id → m_rmaline.m_rmaline_id |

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.ui` | read |
| routine | `c_invoice_candidate_v` | read |
| routine | `c_invoice_createfrom_v` | read |
| routine | `m_inout_candidate_v` | read |
| routine | `m_inout_createfrom_v` | read |
| routine | `m_inoutlinema_returned` | read |
| routine | `m_rma_createfrom_v` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.m_rmaline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
