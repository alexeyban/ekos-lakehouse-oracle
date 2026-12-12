---
title: "C_PAYSCHEDULE"
order: 126
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2fc192
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PAYSCHEDULE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaySchedule`, access level 3 - Client - Org.

## Columns

17 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_payschedule_id` | Payment Schedule | numeric(10,0) | PK | yes |  | Payment Schedule Template |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_paymentterm_id` | Payment Term | numeric(10,0) | → [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | yes |  | The terms of Payment (timing, discount) |
| `percentage` | Percentage | numeric |  | yes |  | Percent of the entire amount |
| `netdays` | Net Days | numeric(10,0) |  | yes |  | Net Days in which payment is due |
| `netday` | Net Day | character(1) |  |  | `1` Monday, `2` Tuesday, `3` Wednesday, [4 more](#codes) | Day when payment is due net |
| `discountdays` | Discount Days | numeric(10,0) |  | yes |  | Number of days from invoice date to be eligible for discount |
| `discount` | Discount % | numeric |  | yes |  | Discount in percent |
| `isvalid` | Valid | character(1) |  | yes | `Y` yes, `N` no | Element is valid; default `'N'::bpchar` |
| `gracedays` | Grace Days | numeric(10,0) |  | yes |  | Days after due date to send first dunning letter |
| `c_payschedule_uu` | C_PaySchedule_UU | character varying(36) |  |  |  | C_PaySchedule_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_payschedule.c_payschedule_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_payschedule.c_payschedule_isvalid_check` | `isvalid = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_PAYMENTTERM](../../../source/data-model/c/c_paymentterm.md) | c_payschedule.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_INVOICEPAYSCHEDULE](../../../source/data-model/c/c_invoicepayschedule.md) | c_invoicepayschedule.c_payschedule_id → c_payschedule.c_payschedule_id | NO ACTION |
| [C_ORDERPAYSCHEDULE](../../../source/data-model/c/c_orderpayschedule.md) | c_orderpayschedule.c_payschedule_id → c_payschedule.c_payschedule_id | NO ACTION |

```mermaid
erDiagram
  C_PAYMENTTERM ||--o{ C_PAYSCHEDULE : ""
  C_PAYSCHEDULE ||--o{ C_INVOICEPAYSCHEDULE : ""
  C_PAYSCHEDULE ||--o{ C_ORDERPAYSCHEDULE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `NETDAY` | `1` | Monday |
| `NETDAY` | `2` | Tuesday |
| `NETDAY` | `3` | Wednesday |
| `NETDAY` | `4` | Thursday |
| `NETDAY` | `5` | Friday |
| `NETDAY` | `6` | Saturday |
| `NETDAY` | `7` | Sunday |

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
| component | `org.adempiere.base` | read |  |  |

## Schema history

7 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_PAYSCHEDULE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_payschedule.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
