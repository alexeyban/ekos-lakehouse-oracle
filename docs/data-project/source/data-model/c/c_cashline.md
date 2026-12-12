---
title: "C_CASHLINE"
order: 44
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.2ebbef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_CASHLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CashLine`, access level 3 - Client - Org.

## Columns

23 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_cashline_id` | Cash Journal Line | numeric(10,0) | PK | yes |  | Cash Journal Line |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_cash_id` | Cash Journal | numeric(10,0) | → [C_CASH](../../../source/data-model/c/c_cash.md) | yes |  | Cash Journal |
| `line` | Line No | numeric(10,0) |  | yes |  | Unique line for this document |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `cashtype` | Cash Type | character(1) |  | yes | `C` Charge, `D` Difference, `E` General Expense, [3 more](#codes) | Source of Cash |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  | Account at the Bank |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  | Additional document charges |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  | Invoice Identifier |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record |
| `amount` | Amount | numeric |  | yes |  | Amount in a defined currency; default `0` |
| `discountamt` | Discount Amount | numeric |  |  |  | Calculated amount of discount; default `0` |
| `writeoffamt` | Write-off Amount | numeric |  |  |  | Amount to write-off; default `0` |
| `isgenerated` | Generated | character(1) |  |  | `Y` yes, `N` no | This Line is generated; default `'N'::bpchar` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed; default `'N'::bpchar` |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  | Payment identifier |
| `c_cashline_uu` | C_CashLine_UU | character varying(36) |  |  |  | C_CashLine_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_cashline.c_cashline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_cashline.c_cashline_isgenerated_check` | `isgenerated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_cashline.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_CASH](../../../source/data-model/c/c_cash.md) | c_cashline.c_cash_id → c_cash.c_cash_id | CASCADE |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_cashline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_cashline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_cashline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_cashline.c_payment_id → c_payment.c_payment_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_ALLOCATIONLINE](../../../source/data-model/c/c_allocationline.md) | c_allocationline.c_cashline_id → c_cashline.c_cashline_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_invoice.c_cashline_id → c_cashline.c_cashline_id | NO ACTION |
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_order.c_cashline_id → c_cashline.c_cashline_id | NO ACTION |

```mermaid
erDiagram
  C_BANKACCOUNT ||--o{ C_CASHLINE : ""
  C_CASH ||--o{ C_CASHLINE : ""
  C_CASHLINE ||--o{ C_ALLOCATIONLINE : ""
  C_CASHLINE ||--o{ C_INVOICE : ""
  C_CASHLINE ||--o{ C_ORDER : ""
  C_CHARGE ||--o{ C_CASHLINE : ""
  C_CURRENCY ||--o{ C_CASHLINE : ""
  C_INVOICE ||--o{ C_CASHLINE : ""
  C_PAYMENT ||--o{ C_CASHLINE : ""
```

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CASHTYPE` | `C` | Charge |
| `CASHTYPE` | `D` | Difference |
| `CASHTYPE` | `E` | General Expense |
| `CASHTYPE` | `I` | Invoice |
| `CASHTYPE` | `R` | General Receipts |
| `CASHTYPE` | `T` | Bank Account Transfer |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| routine | [migr_fix_payment_cashline](../../../source/logic/migr_fix_payment_cashline.md) | read, update |
| routine | `rv_cash_detail` | read |

## Schema history

20 change(s); the latest:

| applied | release | operation | tickets |
|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IDEMPIERE-3862 |

column is given for 1 of 15 rows only: 2020-08-04T01:00 i7.1z (C_CASHLINE_UU).

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_cashline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
