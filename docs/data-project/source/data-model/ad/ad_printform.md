---
title: "AD_PRINTFORM"
order: 115
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.d382e9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# AD_PRINTFORM

Area [AD](../../../source/data-model/ad/index.md) · class **config** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_AD_PrintForm`, access level 6 - System - Client.

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `ad_printform_id` | Print Form | numeric(10,0) | PK | yes | Form |
| `ad_client_id` | Tenant | numeric(10,0) | → [AD_CLIENT](../../../source/data-model/ad/ad_client.md) |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `name` | Name | character varying(60) |  | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `invoice_printformat_id` | Invoice Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) |  | Print Format for printing Invoices |
| `order_printformat_id` | Order Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) (code) |  | Print Format for Orders, Quotes, Offers |
| `remittance_printformat_id` | Remittance Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) (code) |  | Print Format for separate Remittances |
| `shipment_printformat_id` | Shipment Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) (code) |  | Print Format for Shipments, Receipts, Pick Lists |
| `invoice_mailtext_id` | Invoice Mail Text | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) (code) |  | Email text used for sending invoices; ⚠️ may hold personal data (email) |
| `order_mailtext_id` | Order Mail Text | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) (code) |  | Email text used for sending order acknowledgements or quotations |
| `remittance_mailtext_id` | Remittance Mail Text | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) (code) |  | Email text used for sending payment remittances; ⚠️ may hold personal data (email) |
| `shipment_mailtext_id` | Shipment Mail Text | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) (code) |  | Email text used for sending delivery notes |
| `project_mailtext_id` | Project Mail Text | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) (code) |  | Standard text for Project EMails |
| `project_printformat_id` | Project Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) (code) |  | Standard Project Print Format |
| `manuf_order_mailtext_id` | Manufacturing Order Mail Text | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) (code) |  | Email text used for sending Manufacturing Order |
| `manuf_order_printformat_id` | Manufacturing Order Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) (code) |  | Print Format for printing Manufacturing Order |
| `distrib_order_mailtext_id` | Distribution Order Mail Text | numeric(10,0) | → [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) |  | Email text used for sending Distribution Order |
| `distrib_order_printformat_id` | Distribution Order Print Format | numeric(10,0) | → [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) (code) |  | Print Format for printing Distribution Order |
| `ad_printform_uu` | AD_PrintForm_UU | character varying(36) |  |  | AD_PrintForm_UU; default `NULL::character varying` |

values is given for 1 of 25 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `ad_printform.ad_printform_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_CLIENT](../../../source/data-model/ad/ad_client.md) | ad_printform.ad_client_id → ad_client.ad_client_id | NO ACTION |
| [AD_PRINTFORMAT](../../../source/data-model/ad/ad_printformat.md) | ad_printform.invoice_printformat_id → ad_printformat.ad_printformat_id | NO ACTION |
| [R_MAILTEXT](../../../source/data-model/r/r_mailtext.md) | ad_printform.distrib_order_mailtext_id → r_mailtext.r_mailtext_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  AD_CLIENT ||--o{ AD_PRINTFORM : ""
  AD_PRINTFORMAT ||--o{ AD_PRINTFORM : ""
  R_MAILTEXT ||--o{ AD_PRINTFORM : ""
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
| component | `org.adempiere.base` | read, insert |  |  |
| component | `org.adempiere.base.process` | read |  |  |

## Schema history

43 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.ad_printform.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
