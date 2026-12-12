---
title: "C_CASHBOOK"
order: 42
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.6fb702
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_CASHBOOK

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_CashBook`, access level 3 - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_cashbook_id` | Cash Book | numeric(10,0) | PK | yes |  | Cash Book for recording petty cash transactions |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `isdefault` | Default | character(1) |  | yes | `Y` yes, `N` no | Default value; default `'N'::bpchar` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record |
| `c_cashbook_uu` | C_CashBook_UU | character varying(36) |  |  |  | C_CashBook_UU; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_cashbook.c_cashbook_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_cashbook.c_currency_id → c_currency.c_currency_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [AD_ORGINFO](../../../source/data-model/ad/ad_orginfo.md) | ad_orginfo.transfercashbook_id → c_cashbook.c_cashbook_id | NO ACTION |
| [C_CASH](../../../source/data-model/c/c_cash.md) | c_cash.c_cashbook_id → c_cashbook.c_cashbook_id | NO ACTION |
| [C_CASHBOOK_ACCT](../../../source/data-model/c/c_cashbook_acct.md) | c_cashbook_acct.c_cashbook_id → c_cashbook.c_cashbook_id | CASCADE |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_cashbook_id → c_cashbook.c_cashbook_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_cashbook_id → c_cashbook.c_cashbook_id | NO ACTION |
| [C_POS](../../../source/data-model/c/c_pos.md) | c_pos.c_cashbook_id → c_cashbook.c_cashbook_id | NO ACTION |
| [U_POSTERMINAL](../../../source/data-model/u/u_posterminal.md) | u_posterminal.cardtransfercashbook_id → c_cashbook.c_cashbook_id | NO ACTION |

```mermaid
erDiagram
  C_CASHBOOK ||--o{ AD_ORGINFO : ""
  C_CASHBOOK ||--o{ C_CASH : ""
  C_CASHBOOK ||--o{ C_CASHBOOK_ACCT : ""
  C_CASHBOOK ||--o{ C_PAYMENT : ""
  C_CASHBOOK ||--o{ C_PAYMENTTRANSACTION : ""
  C_CASHBOOK ||--o{ C_POS : ""
  C_CASHBOOK ||--o{ U_POSTERMINAL : ""
  C_CURRENCY ||--o{ C_CASHBOOK : ""
```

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
| component | `org.adempiere.base` | read |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |
| routine | `rv_cash_detail` | read |

## Schema history

15 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_CASHBOOK_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_cashbook.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
