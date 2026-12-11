---
title: "C_BANKACCOUNT"
order: 16
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.692060
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BANKACCOUNT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankAccount`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bankaccount_id` | numeric(10,0) | PK | yes | Bank Account |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_bank_id` | numeric(10,0) |  | yes | Bank | [C_BANK](../../../source/data-model/c/c_bank.md) |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `bankaccounttype` | character(1) |  | yes | Bank Account Type |  |  |  |
| `accountno` | character varying(20) |  | yes | Account No |  |  |  |
| `currentbalance` | numeric |  | yes | Current balance |  |  |  |
| `creditlimit` | numeric |  | yes | Credit limit |  |  |  |
| `isdefault` | character(1) |  | yes | Default |  |  |  |
| `iban` | character varying(40) |  |  | IBAN |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `bban` | character varying(40) |  |  | BBAN |  |  |  |
| `paymentexportclass` | character varying(60) |  |  | Payment Export Class |  |  |  |
| `c_bankaccount_uu` | character varying(36) |  |  | C_BankAccount_UU |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `value` | character varying(40) |  | yes | Search Key |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_bankaccount.c_bankaccount_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BANK](../../../source/data-model/c/c_bank.md) | c_bankaccount.c_bank_id → c_bank.c_bank_id | CASCADE |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_bankaccount.c_currency_id → c_currency.c_currency_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_BANKACCOUNTDOC](../../../source/data-model/c/c_bankaccountdoc.md) | c_bankaccountdoc.c_bankaccount_id → c_bankaccount.c_bankaccount_id | CASCADE |
| [C_BANKACCOUNT_ACCT](../../../source/data-model/c/c_bankaccount_acct.md) | c_bankaccount_acct.c_bankaccount_id → c_bankaccount.c_bankaccount_id | CASCADE |
| [C_BANKACCOUNT_PROCESSOR](../../../source/data-model/c/c_bankaccount_processor.md) | c_bankaccount_processor.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_BANKSTATEMENT](../../../source/data-model/c/c_bankstatement.md) | c_bankstatement.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_BANKSTATEMENTLOADER](../../../source/data-model/c/c_bankstatementloader.md) | c_bankstatementloader.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_BANKTRANSFER](../../../source/data-model/c/c_banktransfer.md) | c_banktransfer.from_c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_CASHLINE](../../../source/data-model/c/c_cashline.md) | c_cashline.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) | c_depositbatch.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_ELEMENTVALUE](../../../source/data-model/c/c_elementvalue.md) | c_elementvalue.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) | c_paymentprocessor.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_PAYSELECTION](../../../source/data-model/c/c_payselection.md) | c_payselection.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_POS](../../../source/data-model/c/c_pos.md) | c_pos.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| `I_BANKSTATEMENT` | i_bankstatement.c_bankaccount_id → c_bankaccount.c_bankaccount_id | SET NULL |
| `I_PAYMENT` | i_payment.c_bankaccount_id → c_bankaccount.c_bankaccount_id | SET NULL |
| [U_POSTERMINAL](../../../source/data-model/u/u_posterminal.md) | u_posterminal.card_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |

```mermaid
erDiagram
  C_BANK ||--o{ C_BANKACCOUNT : ""
  C_BANKACCOUNT ||--o{ C_BANKACCOUNTDOC : ""
  C_BANKACCOUNT ||--o{ C_BANKACCOUNT_ACCT : ""
  C_BANKACCOUNT ||--o{ C_BANKACCOUNT_PROCESSOR : ""
  C_BANKACCOUNT ||--o{ C_BANKSTATEMENT : ""
  C_BANKACCOUNT ||--o{ C_BANKSTATEMENTLOADER : ""
  C_BANKACCOUNT ||--o{ C_BANKTRANSFER : ""
  C_BANKACCOUNT ||--o{ C_CASHLINE : ""
  C_BANKACCOUNT ||--o{ C_DEPOSITBATCH : ""
  C_BANKACCOUNT ||--o{ C_ELEMENTVALUE : ""
  C_BANKACCOUNT ||--o{ C_PAYMENT : ""
  C_BANKACCOUNT ||--o{ C_PAYMENTPROCESSOR : ""
  C_BANKACCOUNT ||--o{ C_PAYMENTTRANSACTION : ""
  C_BANKACCOUNT ||--o{ C_PAYSELECTION : ""
  C_BANKACCOUNT ||--o{ C_POS : ""
  C_BANKACCOUNT ||--o{ I_BANKSTATEMENT : ""
  C_BANKACCOUNT ||--o{ I_PAYMENT : ""
  C_BANKACCOUNT ||--o{ U_POSTERMINAL : ""
  C_CURRENCY ||--o{ C_BANKACCOUNT : ""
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
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |
| routine | `c_payselection_check_v` | read |  |  |
| routine | `c_payselection_check_vt` | read |  |  |

## Schema history

36 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | BBAN | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IBAN | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_bankaccount.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
