---
title: "C_DUNNINGRUNLINE"
order: 87
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.8f24ab
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_DUNNINGRUNLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DunningRunLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_dunningrunline_id` | numeric(10,0) | PK | yes | Dunning Run Line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_dunningrunentry_id` | numeric(10,0) |  | yes | Dunning Run Entry | [C_DUNNINGRUNENTRY](../../../source/data-model/c/c_dunningrunentry.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `amt` | numeric |  | yes | Amount |  |  |  |
| `convertedamt` | numeric |  | yes | Converted Amount |  |  |  |
| `daysdue` | numeric(10,0) |  | yes | Days due |  |  |  |
| `timesdunned` | numeric(10,0) |  | yes | Times Dunned |  |  |  |
| `interestamt` | numeric |  | yes | Interest Amount |  |  |  |
| `feeamt` | numeric |  | yes | Fee Amount |  |  |  |
| `totalamt` | numeric |  | yes | Total Amount |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `isindispute` | character(1) |  | yes | In Dispute |  |  |  |
| `openamt` | numeric |  | yes | Open Amount |  |  |  |
| `c_invoicepayschedule_id` | numeric(10,0) |  |  | Invoice Payment Schedule | [C_INVOICEPAYSCHEDULE](../../../source/data-model/c/c_invoicepayschedule.md) |  |  |
| `c_dunningrunline_uu` | character varying(36) |  |  | C_DunningRunLine_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| routine | `c_dunning_line_v` | read |  |  |
| routine | `c_dunning_line_vt` | read |  |  |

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

## Notes

<!-- ekos:manual id="table.c_dunningrunline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
