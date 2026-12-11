---
title: "C_BANKSTATEMENTLINE"
order: 21
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.086067
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BANKSTATEMENTLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankStatementLine`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bankstatementline_id` | numeric(10,0) | PK | yes | Bank statement line |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_bankstatement_id` | numeric(10,0) |  | yes | Bank Statement | [C_BANKSTATEMENT](../../../source/data-model/c/c_bankstatement.md) |  |  |
| `line` | numeric(10,0) |  | yes | Line No |  |  |  |
| `description` | character varying(1000) |  |  | Description |  |  |  |
| `isreversal` | character(1) |  | yes | Reversal |  |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `valutadate` | timestamp without time zone |  | yes | Effective date |  |  |  |
| `dateacct` | timestamp without time zone |  | yes | Account Date |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `trxamt` | numeric |  | yes | Transaction Amount |  |  |  |
| `stmtamt` | numeric |  | yes | Statement amount |  |  |  |
| `c_charge_id` | numeric(10,0) |  |  | Charge | [C_CHARGE](../../../source/data-model/c/c_charge.md) |  |  |
| `chargeamt` | numeric |  | yes | Charge amount |  |  |  |
| `interestamt` | numeric |  | yes | Interest Amount |  |  |  |
| `memo` | character varying(4000) |  |  | Memo |  |  |  |
| `referenceno` | character varying(255) |  |  | Reference No |  |  |  |
| `ismanual` | character(1) |  | yes | Manual |  |  |  |
| `efttrxid` | character varying(40) |  |  | EFT Trx ID |  |  |  |
| `efttrxtype` | character varying(255) |  |  | EFT Trx Type |  |  |  |
| `eftmemo` | character varying(4000) |  |  | EFT Memo |  |  |  |
| `eftpayee` | character varying(255) |  |  | EFT Payee |  |  |  |
| `eftpayeeaccount` | character varying(40) |  |  | EFT Payee Account |  |  |  |
| `createpayment` | character(1) |  |  | Create Payment |  |  |  |
| `statementlinedate` | timestamp without time zone |  | yes | Statement Line Date |  |  |  |
| `eftstatementlinedate` | timestamp without time zone |  |  | EFT Statement Line Date |  |  |  |
| `eftvalutadate` | timestamp without time zone |  |  | EFT Effective Date |  |  |  |
| `eftreference` | character varying(255) |  |  | EFT Reference |  |  |  |
| `eftcurrency` | character varying(20) |  |  | EFT Currency |  |  |  |
| `eftamt` | numeric |  |  | EFT Amount |  |  |  |
| `eftcheckno` | character varying(20) |  |  | EFT Check No |  |  |  |
| `matchstatement` | character(1) |  |  | Match Statement |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  |  | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_invoice_id` | numeric(10,0) |  |  | Invoice | [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `c_bankstatementline_uu` | character varying(36) |  |  | C_BankStatementLine_UU |  |  |  |
| `c_depositbatch_id` | numeric(10,0) |  |  | Deposit Batch | [C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_bankstatementline.c_bankstatementline_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankstatementline.c_bankstatementline_isreversal_check` | `isreversal = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BANKSTATEMENT](../../../source/data-model/c/c_bankstatement.md) | c_bankstatementline.c_bankstatement_id → c_bankstatement.c_bankstatement_id | CASCADE |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bankstatementline.c_bpartner_id → c_bpartner.c_bpartner_id | NO ACTION |
| [C_CHARGE](../../../source/data-model/c/c_charge.md) | c_bankstatementline.c_charge_id → c_charge.c_charge_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_bankstatementline.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) | c_bankstatementline.c_depositbatch_id → c_depositbatch.c_depositbatch_id | NO ACTION |
| [C_INVOICE](../../../source/data-model/c/c_invoice.md) | c_bankstatementline.c_invoice_id → c_invoice.c_invoice_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_bankstatementline.c_payment_id → c_payment.c_payment_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| `I_BANKSTATEMENT` | i_bankstatement.c_bankstatementline_id → c_bankstatementline.c_bankstatementline_id | SET NULL |

```mermaid
erDiagram
  C_BANKSTATEMENT ||--o{ C_BANKSTATEMENTLINE : ""
  C_BANKSTATEMENTLINE ||--o{ I_BANKSTATEMENT : ""
  C_BPARTNER ||--o{ C_BANKSTATEMENTLINE : ""
  C_CHARGE ||--o{ C_BANKSTATEMENTLINE : ""
  C_CURRENCY ||--o{ C_BANKSTATEMENTLINE : ""
  C_DEPOSITBATCH ||--o{ C_BANKSTATEMENTLINE : ""
  C_INVOICE ||--o{ C_BANKSTATEMENTLINE : ""
  C_PAYMENT ||--o{ C_BANKSTATEMENTLINE : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **deleted_by_cascade**
- change log: **unknown**
- evidence: 2 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | read, update |  |  |
| component | `org.adempiere.base.process` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |

## Schema history

66 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-30T12:00 | iD12 | `add_constraint` |  | IDEMPERIE-5329 |
| 2024-04-30T12:00 | iD12 | `add_constraint` |  | IDEMPERIE-5329 |
| 2024-04-30T12:00 | iD12 | `add_column` | C_DepositBatch_ID | IDEMPERIE-5329 |
| 2024-04-30T12:00 | iD12 | `add_column` | C_DepositBatch_ID | IDEMPERIE-5329 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2022-01-10T20:35 | i9 | `modify_column` | Memo | IDEMPIERE-5146 |
| 2022-01-10T20:35 | i9 | `modify_column` | EftReference | IDEMPIERE-5146 |
| 2022-01-10T20:35 | i9 | `modify_column` | EftTrxType | IDEMPIERE-5146 |
| 2022-01-10T20:35 | i9 | `modify_column` | ReferenceNo | IDEMPIERE-5146 |
| 2022-01-10T20:35 | i9 | `modify_column` | EftMemo | IDEMPIERE-5146 |
| 2022-01-10T20:35 | i9 | `modify_column` | Memo | IDEMPIERE-5146 |
| 2022-01-10T20:35 | i9 | `modify_column` | Description | IDEMPIERE-5146 |
| 2022-01-10T20:35 | i9 | `modify_column` | EftReference | IDEMPIERE-5146 |
| 2022-01-10T20:35 | i9 | `modify_column` | EftTrxType | IDEMPIERE-5146 |

## Notes

<!-- ekos:manual id="table.c_bankstatementline.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
