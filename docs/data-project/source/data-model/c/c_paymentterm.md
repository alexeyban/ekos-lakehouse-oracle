---
title: "C_PAYMENTTERM"
order: 123
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.dee401
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PAYMENTTERM

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaymentTerm`, access level 3 - Client - Org.

## Columns

30 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `c_paymentterm_id` | Payment Term | numeric(10,0) | yes |  | The terms of Payment (timing, discount) |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `name` | Name | character varying(60) | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  | Optional short description of the record |
| `documentnote` | Document Note | character varying(2000) |  |  | Additional information for a Document |
| `afterdelivery` | After Delivery | character(1) | yes | `Y` yes, `N` no | Due after delivery rather than after invoicing; default `'N'::bpchar` |
| `isduefixed` | Fixed due date | character(1) | yes | `Y` yes, `N` no | Payment is due on a fixed date; default `'N'::bpchar` |
| `netdays` | Net Days | numeric(10,0) | yes |  | Net Days in which payment is due |
| `gracedays` | Grace Days | numeric(10,0) | yes |  | Days after due date to send first dunning letter |
| `fixmonthcutoff` | Fix month cutoff | numeric(10,0) |  |  | Last day to include for next due date |
| `fixmonthday` | Fix month day | numeric(10,0) |  |  | Day of the month of the due date |
| `fixmonthoffset` | Fix month offset | numeric(10,0) |  |  | Number of months (0=same, 1=following) |
| `discountdays` | Discount Days | numeric(10,0) | yes |  | Number of days from invoice date to be eligible for discount |
| `discount` | Discount % | numeric | yes |  | Discount in percent |
| `discountdays2` | Discount Days 2 | numeric(10,0) | yes |  | Number of days from invoice date to be eligible for discount |
| `discount2` | Discount 2 % | numeric | yes |  | Discount in percent |
| `isnextbusinessday` | Next Business Day | character(1) |  | `Y` yes, `N` no | Payment due on the next business day; default `'Y'::bpchar` |
| `isdefault` | Default | character(1) |  | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `value` | Search Key | character varying(40) | yes |  | Search key for the record in the format required - must be unique |
| `netday` | Net Day | character(1) |  | `1` Monday, `2` Tuesday, `3` Wednesday, [4 more](#codes) | Day when payment is due net |
| `isvalid` | Valid | character(1) | yes | `Y` yes, `N` no | Element is valid; default `'N'::bpchar` |
| `processing` | Process Now | character(1) |  | `Y` yes, `N` no | Process Now |
| `paymenttermusage` | Payment Term Usage | character(1) | yes | `B` Both, `P` Purchases, `S` Sales | Payment term usage indicates if this payment term is used for sales, purchases or both.; default `'B'::bpchar` |
| `c_paymentterm_uu` | C_PaymentTerm_UU | character varying(36) |  |  | C_PaymentTerm_UU; default `NULL::character varying` |

key is given for 1 of 30 rows only: `c_paymentterm_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `c_paymentterm.c_paymentterm_afterdelivery_check` | `afterdelivery = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentterm.c_paymentterm_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentterm.c_paymentterm_isduefixed_check` | `isduefixed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentterm.c_paymentterm_isnextbusinessday_check` | `isnextbusinessday = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bpartner.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_DUNNINGLEVEL](../../../source/data-model/c/c_dunninglevel.md) | c_dunninglevel.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_PAYMENTTERM_TRL](../../../source/data-model/c/c_paymentterm_trl.md) | c_paymentterm_trl.c_paymentterm_id → c_paymentterm.c_paymentterm_id | CASCADE |
| [C_PAYSCHEDULE](../../../source/data-model/c/c_payschedule.md) | c_payschedule.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_PROJECT](../../../source/data-model/c/c_project.md) | c_project.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| [C_WITHHOLDING](../../../source/data-model/c/c_withholding.md) | c_withholding.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |
| `I_INVOICE` | i_invoice.c_paymentterm_id → c_paymentterm.c_paymentterm_id | SET NULL |
| `I_ORDER` | i_order.c_paymentterm_id → c_paymentterm.c_paymentterm_id | SET NULL |
| [W_STORE](../../../source/data-model/w/w_store.md) | w_store.c_paymentterm_id → c_paymentterm.c_paymentterm_id | NO ACTION |

```mermaid
erDiagram
  C_PAYMENTTERM ||--o{ C_BPARTNER : ""
  C_PAYMENTTERM ||--o{ C_DUNNINGLEVEL : ""
  C_PAYMENTTERM ||--o{ C_INVOICE : ""
  C_PAYMENTTERM ||--o{ C_ORDER : ""
  C_PAYMENTTERM ||--o{ C_PAYMENTTERM_TRL : ""
  C_PAYMENTTERM ||--o{ C_PAYSCHEDULE : ""
  C_PAYMENTTERM ||--o{ C_PROJECT : ""
  C_PAYMENTTERM ||--o{ C_WITHHOLDING : ""
  C_PAYMENTTERM ||--o{ I_INVOICE : ""
  C_PAYMENTTERM ||--o{ I_ORDER : ""
  C_PAYMENTTERM ||--o{ W_STORE : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `NETDAY` | `1` | Monday |
| `NETDAY` | `2` | Tuesday |
| `NETDAY` | `3` | Wednesday |
| `NETDAY` | `4` | Thursday |
| `NETDAY` | `5` | Friday |
| `NETDAY` | `6` | Saturday |
| `NETDAY` | `7` | Sunday |
| `PAYMENTTERMUSAGE` | `B` | Both |
| `PAYMENTTERMUSAGE` | `P` | Purchases |
| `PAYMENTTERMUSAGE` | `S` | Sales |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, insert |
| component | `org.adempiere.base.process` | read |
| routine | `C_ORDER_HEADER_V` | read |
| routine | [adempiere.paymenttermduedate](../../../source/logic/adempiere.paymenttermduedate.md) | read |
| routine | `c_dunning_line_v` | read |
| routine | `c_dunning_line_vt` | read |
| routine | `c_invoice_header_v` | read |
| routine | `c_invoice_header_vt` | read |
| routine | `c_order_header_v` | read |
| routine | `c_order_header_vt` | read |
| routine | `c_project_header_v` | read |
| routine | `c_project_header_vt` | read |
| routine | [paymentTermDiscount](../../../source/logic/paymenttermdiscount.md) | read |
| routine | [paymenttermDiscount](../../../source/logic/paymenttermdiscount.md) | read |
| routine | [paymenttermDueDate](../../../source/logic/paymenttermduedate.md) | read |
| routine | [paymenttermDueDays](../../../source/logic/paymenttermduedays.md) | read |
| routine | [paymenttermduedate](../../../source/logic/paymenttermduedate.md) | read |
| routine | `rv_openitem` | read |
| routine | `rv_openitemtodate` | read |

## Schema history

22 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `create_index` |  | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_paymentterm.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
