---
title: "C_DUNNINGRUNLINE"
order: 87
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.f4a05f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_DUNNINGRUNLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DunningRunLine`, access level 3 - Client - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_dunningrunline_id` | Dunning Run Line | numeric(10,0) | PK | yes |  | Dunning Run Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_dunningrunentry_id` | Dunning Run Entry | numeric(10,0) | → [C_DUNNINGRUNENTRY](../../../source/data-model/c/c_dunningrunentry.md) | yes |  | Dunning Run Entry |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  | Payment identifier |
| `amt` | Amount | numeric |  | yes |  | Amount; default `0` |
| `convertedamt` | Converted Amount | numeric |  | yes |  | Converted Amount; default `0` |
| `daysdue` | Days due | numeric(10,0) |  | yes |  | Number of days due (negative: due in number of days); default `0` |
| `timesdunned` | Times Dunned | numeric(10,0) |  | yes |  | Number of times dunned previously; default `0` |
| `interestamt` | Interest Amount | numeric |  | yes |  | Interest Amount; default `0` |
| `feeamt` | Fee Amount | numeric |  | yes |  | Fee amount in invoice currency; default `0` |
| `totalamt` | Total Amount | numeric |  | yes |  | Total Amount; default `0` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `isindispute` | In Dispute | character(1) |  | yes | `Y` yes, `N` no | Document is in dispute; default `'N'::bpchar` |
| `openamt` | Open Amount | numeric |  | yes |  | Open item amount |
| `c_invoicepayschedule_id` | Invoice Payment Schedule | numeric(10,0) | → [C_INVOICEPAYSCHEDULE](../../../source/data-model/c/c_invoicepayschedule.md) |  |  | Invoice Payment Schedule |
| `c_dunningrunline_uu` | C_DunningRunLine_UU | character varying(36) |  |  |  | C_DunningRunLine_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_dunningrunline.c_dunningrunline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_dunningrunline.c_dunningrunline_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_DUNNINGRUNENTRY](../../../source/data-model/c/c_dunningrunentry.md) | c_dunningrunline.c_dunningrunentry_id → c_dunningrunentry.c_dunningrunentry_id | CASCADE |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_dunningrunline.c_invoice_id → c_invoice.c_invoice_id | SET NULL |
| [C_INVOICEPAYSCHEDULE](../../../source/data-model/c/c_invoicepayschedule.md) | c_dunningrunline.c_invoicepayschedule_id → c_invoicepayschedule.c_invoicepayschedule_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_dunningrunline.c_payment_id → c_payment.c_payment_id | SET NULL |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_DUNNINGRUNENTRY ||--o{ C_DUNNINGRUNLINE : ""
  C_INVOICE ||--o{ C_DUNNINGRUNLINE : ""
  C_INVOICEPAYSCHEDULE ||--o{ C_DUNNINGRUNLINE : ""
  C_PAYMENT ||--o{ C_DUNNINGRUNLINE : ""
```

## How it changes

- updates: **po_only**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| routine | `c_dunning_line_v` | read |
| routine | `c_dunning_line_vt` | read |

## Schema history

13 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_DUNNINGRUNLINE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_dunningrunline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
