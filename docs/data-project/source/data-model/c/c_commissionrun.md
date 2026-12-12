---
title: "C_COMMISSIONRUN"
order: 58
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.a42064
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_COMMISSIONRUN

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CommissionRun`, access level 1 - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_commissionrun_id` | Commission Run | numeric(10,0) | PK | yes |  | Commission Run or Process |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_commission_id` | Commission | numeric(10,0) | → [C_COMMISSION](../../../source/data-model/c/c_commission.md) | yes |  | Commission |
| `startdate` | Start Date | timestamp without time zone |  | yes |  | First effective day (inclusive) |
| `grandtotal` | Grand Total | numeric |  | yes |  | Total amount of document; default `0` |
| `processing` | Process Now | character(1) |  |  | `Y` yes, `N` no | Process Now |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `c_commissionrun_uu` | C_CommissionRun_UU | character varying(36) |  |  |  | C_CommissionRun_UU; default `NULL::character varying` |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier; default `NULL::numeric` |

## Check constraints

| name | expression |
|---|---|
| `c_commissionrun.c_commissionrun_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_commissionrun.c_commissionrun_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSION](../../../source/data-model/c/c_commission.md) | c_commissionrun.c_commission_id → c_commission.c_commission_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_commissionrun.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_COMMISSIONAMT](../../../source/data-model/c/c_commissionamt.md) | c_commissionamt.c_commissionrun_id → c_commissionrun.c_commissionrun_id | CASCADE |

```mermaid
erDiagram
  C_COMMISSION ||--o{ C_COMMISSIONRUN : ""
  C_COMMISSIONRUN ||--o{ C_COMMISSIONAMT : ""
  C_INVOICE ||--o{ C_COMMISSIONRUN : ""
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
| routine | `rv_commissionrundetail` | read |  |  |

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-03-17T17:04 | i9 | `add_column` | C_Invoice_ID | IDEMPIERE-5233 |
| 2022-03-17T17:04 | i9 | `add_constraint` |  | IDEMPIERE-5233 |
| 2022-03-17T17:04 | i9 | `add_constraint` |  | IDEMPIERE-5233 |
| 2022-03-17T17:04 | i9 | `add_column` | C_Invoice_ID | IDEMPIERE-5233 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCUMENTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_commissionrun.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
