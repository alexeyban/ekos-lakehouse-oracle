---
title: "C_INVOICESCHEDULE"
order: 99
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.832e1c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_INVOICESCHEDULE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_InvoiceSchedule`, access level 3 - Client - Org.

## Columns

20 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_invoiceschedule_id` | Invoice Schedule | numeric(10,0) | yes |  | Schedule for generating Invoices |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `isamount` | Amount Limit | character(1) | yes | `Y` yes, `N` no | Send invoices only if the amount exceeds the limit; default `'N'::bpchar` |
| `amt` | Amount | numeric |  |  | Amount; default `0` |
| `invoicefrequency` | Invoice Frequency | character(1) | yes | `D` Daily, `M` Monthly, `T` Twice Monthly, [1 more](#codes) | How often invoices will be generated |
| `invoiceweekday` | Invoice Week Day | character(1) |  | `1` Monday, `2` Tuesday, `3` Wednesday, [4 more](#codes) | Day to generate invoices |
| `invoiceweekdaycutoff` | Invoice weekday cutoff | character(1) |  | `1` Monday, `2` Tuesday, `3` Wednesday, [4 more](#codes) | Last day in the week for shipments to be included |
| `eveninvoiceweek` | Invoice on even weeks | character(1) |  | `Y` yes, `N` no | Send invoices on even weeks; default `'Y'::bpchar` |
| `invoiceday` | Invoice Day | numeric(10,0) |  |  | Day of Invoice Generation |
| `invoicedaycutoff` | Invoice day cut-off | numeric(10,0) |  |  | Last day for including shipments |
| `isdefault` | Default | character(1) | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `c_invoiceschedule_uu` | C_InvoiceSchedule_UU | character varying(36) |  |  | C_InvoiceSchedule_UU; default `NULL::character varying` |

key is given for 1 of 20 rows only: `c_invoiceschedule_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `c_invoiceschedule.c_invoiceschedule_eveninvoiceweek_check` | `eveninvoiceweek = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoiceschedule.c_invoiceschedule_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_invoiceschedule.c_invoiceschedule_isamount_check` | `isamount = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.c_invoiceschedule_id → c_invoiceschedule.c_invoiceschedule_id | NO ACTION |

```mermaid
erDiagram
  C_INVOICESCHEDULE ||--o{ C_BPARTNER : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `INVOICEFREQUENCY` | `D` | Daily |
| `INVOICEFREQUENCY` | `M` | Monthly |
| `INVOICEFREQUENCY` | `T` | Twice Monthly |
| `INVOICEFREQUENCY` | `W` | Weekly |
| `INVOICEWEEKDAY` | `1` | Monday |
| `INVOICEWEEKDAY` | `2` | Tuesday |
| `INVOICEWEEKDAY` | `3` | Wednesday |
| `INVOICEWEEKDAY` | `4` | Thursday |
| `INVOICEWEEKDAY` | `5` | Friday |
| `INVOICEWEEKDAY` | `6` | Saturday |
| `INVOICEWEEKDAY` | `7` | Sunday |
| `INVOICEWEEKDAYCUTOFF` | `1` | Monday |
| `INVOICEWEEKDAYCUTOFF` | `2` | Tuesday |
| `INVOICEWEEKDAYCUTOFF` | `3` | Wednesday |
| `INVOICEWEEKDAYCUTOFF` | `4` | Thursday |
| `INVOICEWEEKDAYCUTOFF` | `5` | Friday |
| `INVOICEWEEKDAYCUTOFF` | `6` | Saturday |
| `INVOICEWEEKDAYCUTOFF` | `7` | Sunday |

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
| routine | `c_invoice_candidate_v` | read |  |  |

## Schema history

13 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_INVOICESCHEDULE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.Amt.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.InvoiceDay.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.InvoiceWeekDay.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_invoiceschedule.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
