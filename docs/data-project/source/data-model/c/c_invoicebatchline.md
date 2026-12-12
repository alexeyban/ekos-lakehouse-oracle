---
title: "C_INVOICEBATCHLINE"
order: 96
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a454a2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_INVOICEBATCHLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_InvoiceBatchLine`, access level 1 - Org.

## Columns

35 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_invoicebatchline_id` | Invoice Batch Line | numeric(10,0) | PK | yes | Expense Invoice Batch Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | → [AD_ORG](../../../source/data-model/ad/ad_org.md) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_invoicebatch_id` | Invoice Batch | numeric(10,0) | → [C_INVOICEBATCH](../../../source/data-model/c/c_invoicebatch.md) | yes | Expense Invoice Batch Header |
| `line` | Line No | numeric(10,0) |  | yes | Unique line for this document; default `0` |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes | Document type or rules |
| `documentno` | Document No | character varying(30) |  | yes | Document sequence number of the document |
| `dateinvoiced` | Date Invoiced | timestamp without time zone |  | yes | Date printed on Invoice |
| `dateacct` | Account Date | timestamp without time zone |  | yes | Accounting Date |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes | Identifies a Business Partner |
| `c_bpartner_location_id` | Partner Location | numeric(10,0) | → [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | yes | Identifies the (ship to) address for this Business Partner |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  | User within the system - Internal or Business Partner Contact |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) | yes | Additional document charges |
| `qtyentered` | Quantity | numeric |  | yes | The Quantity Entered is based on the selected UoM; default `0` |
| `priceentered` | Price | numeric |  | yes | Price Entered - the price based on the selected/base UoM; default `0` |
| `istaxincluded` | Price includes Tax | character(1) |  | yes | Tax is included in the price; default `'N'::bpchar` |
| `linenetamt` | Line Amount | numeric |  | yes | Line Extended Amount (Quantity * Actual Price) without Freight and Charges; default `0` |
| `c_tax_id` | Tax | numeric(10,0) | → [C_TAX](../../../source/data-model/c/c_tax.md) | yes | Tax identifier |
| `taxamt` | Tax Amount | numeric |  | yes | Tax Amount for a document; default `0` |
| `linetotalamt` | Line Total | numeric |  | yes | Total line amount incl. Tax; default `0` |
| `c_project_id` | Project | numeric(10,0) | → [C_PROJECT](../../../source/data-model/c/c_project.md) |  | Financial Project |
| `c_activity_id` | Activity | numeric(10,0) | → [C_ACTIVITY](../../../source/data-model/c/c_activity.md) |  | Business Activity |
| `ad_orgtrx_id` | Trx Organization | numeric(10,0) |  |  | Performing or initiating organization |
| `user1_id` | User Element List 1 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) |  | User defined list element #1 |
| `user2_id` | User Element List 2 | numeric(10,0) | → [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) (code) |  | User defined list element #2 |
| `processed` | Processed | character(1) |  | yes | The document has been processed; default `'N'::bpchar` |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  | Invoice Identifier |
| `c_invoiceline_id` | Invoice Line | numeric(10,0) | → [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) |  | Invoice Detail Line |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `c_invoicebatchline_uu` | C_InvoiceBatchLine_UU | character varying(36) |  |  | C_InvoiceBatchLine_UU; default `NULL::character varying` |

values is given for 3 of 35 rows only: `isactive` (`Y` yes, `N` no); `istaxincluded` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_invoicebatchline.c_invoicebatchline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoicebatchline.c_invoicebatchline_istaxincluded_check` | `istaxincluded = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoicebatchline.c_invoicebatchline_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_ORG](../../../source/data-model/ad/ad_org.md) | c_invoicebatchline.ad_org_id → ad_org.ad_org_id | NO ACTION |
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_invoicebatchline.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_ACTIVITY](../../../source/data-model/c/c_activity.md) | c_invoicebatchline.c_activity_id → c_activity.c_activity_id | NO ACTION |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_invoicebatchline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_BPARTNER_LOCATION](../../../source/data-model/c/c_bpartner_location.md) | c_invoicebatchline.c_bpartner_location_id → c_bpartner_location.c_bpartner_location_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_invoicebatchline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_invoicebatchline.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_invoicebatchline.user1_id → c_elementvalue.c_elementvalue_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoicebatchline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_INVOICEBATCH](../../../source/data-model/c/c_invoicebatch.md) | c_invoicebatchline.c_invoicebatch_id → c_invoicebatch.c_invoicebatch_id | CASCADE |
| [C_INVOICELINE](../../../source/data-model/c/c_invoiceline.md) | c_invoicebatchline.c_invoiceline_id → c_invoiceline.c_invoiceline_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_invoicebatchline.c_project_id → c_project.c_project_id | NO ACTION |
| [C_TAX](../../../source/data-model/c/c_tax.md) | c_invoicebatchline.c_tax_id → c_tax.c_tax_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_ORG ||--o{ C_INVOICEBATCHLINE : ""
  AD_USER ||--o{ C_INVOICEBATCHLINE : ""
  C_ACTIVITY ||--o{ C_INVOICEBATCHLINE : ""
  C_BPARTNER ||--o{ C_INVOICEBATCHLINE : ""
  C_BPARTNER_LOCATION ||--o{ C_INVOICEBATCHLINE : ""
  C_CHARGE ||--o{ C_INVOICEBATCHLINE : ""
  C_DOCTYPE ||--o{ C_INVOICEBATCHLINE : ""
  C_ELEMENTVALUE ||--o{ C_INVOICEBATCHLINE : ""
  C_INVOICE ||--o{ C_INVOICEBATCHLINE : ""
  C_INVOICEBATCH ||--o{ C_INVOICEBATCHLINE : ""
  C_INVOICELINE ||--o{ C_INVOICEBATCHLINE : ""
  C_PROJECT ||--o{ C_INVOICEBATCHLINE : ""
  C_TAX ||--o{ C_INVOICEBATCHLINE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.callout` | read |  |  |

## Schema history

51 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_Department_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_column` | C_CostCenter_ID | IDEMPIERE-5598 |
| 2024-05-14T13:59 | iD13 | `add_constraint` |  | IDEMPIERE-5598 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `model_column_missing` | `columns.C_CostCenter_ID` | unexplained |
| `model_column_missing` | `columns.C_Department_ID` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_invoicebatchline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
