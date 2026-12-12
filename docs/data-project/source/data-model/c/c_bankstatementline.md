---
title: "C_BANKSTATEMENTLINE"
order: 21
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.e892c3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BANKSTATEMENTLINE

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankStatementLine`, access level 3 - Client - Org.

## Columns

43 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | notes |
|---|---|---|---|---|---|
| `c_bankstatementline_id` | Bank statement line | numeric(10,0) | PK | yes | Line on a statement from this Bank |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes | User who updated this records |
| `c_bankstatement_id` | Bank Statement | numeric(10,0) | → [C_BANKSTATEMENT](../../../source/data-model/c/c_bankstatement.md) | yes | Bank Statement of account |
| `line` | Line No | numeric(10,0) |  | yes | Unique line for this document |
| `description` | Description | character varying(1000) |  |  | Optional short description of the record |
| `isreversal` | Reversal | character(1) |  | yes | This is a reversing transaction; default `'N'::bpchar` |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  | Payment identifier |
| `valutadate` | Effective date | timestamp without time zone |  | yes | Date when money is available |
| `dateacct` | Account Date | timestamp without time zone |  | yes | Accounting Date |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes | The Currency for this record |
| `trxamt` | Transaction Amount | numeric |  | yes | Amount of a transaction; default `0` |
| `stmtamt` | Statement amount | numeric |  | yes | Statement Amount; default `0` |
| `c_charge_id` | Charge | numeric(10,0) | → [C_CHARGE](../../../source/data-model/c/c_charge.md) |  | Additional document charges |
| `chargeamt` | Charge amount | numeric |  | yes | Charge Amount; default `0` |
| `interestamt` | Interest Amount | numeric |  | yes | Interest Amount; default `0` |
| `memo` | Memo | character varying(4000) |  |  | Memo Text |
| `referenceno` | Reference No | character varying(255) |  |  | Your customer or vendor number at the Business Partner&#039;s site |
| `ismanual` | Manual | character(1) |  | yes | This is a manual process; default `'N'::bpchar` |
| `efttrxid` | EFT Trx ID | character varying(40) |  |  | Electronic Funds Transfer Transaction ID |
| `efttrxtype` | EFT Trx Type | character varying(255) |  |  | Electronic Funds Transfer Transaction Type |
| `eftmemo` | EFT Memo | character varying(4000) |  |  | Electronic Funds Transfer Memo |
| `eftpayee` | EFT Payee | character varying(255) |  |  | Electronic Funds Transfer Payee information |
| `eftpayeeaccount` | EFT Payee Account | character varying(40) |  |  | Electronic Funds Transfer Payee Account Information |
| `createpayment` | Create Payment | character(1) |  |  | Create Payment |
| `statementlinedate` | Statement Line Date | timestamp without time zone |  | yes | Date of the Statement Line |
| `eftstatementlinedate` | EFT Statement Line Date | timestamp without time zone |  |  | Electronic Funds Transfer Statement Line Date |
| `eftvalutadate` | EFT Effective Date | timestamp without time zone |  |  | Electronic Funds Transfer Valuta (effective) Date |
| `eftreference` | EFT Reference | character varying(255) |  |  | Electronic Funds Transfer Reference |
| `eftcurrency` | EFT Currency | character varying(20) |  |  | Electronic Funds Transfer Currency |
| `eftamt` | EFT Amount | numeric |  |  | Electronic Funds Transfer Amount; default `0` |
| `eftcheckno` | EFT Check No | character varying(20) |  |  | Electronic Funds Transfer Check No |
| `matchstatement` | Match Statement | character(1) |  |  | Match Statement |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  | Identifies a Business Partner |
| `c_invoice_id` | Invoice | numeric(10,0) | → [C_INVOICE](../../../source/data-model/c/c_invoice.md) |  | Invoice Identifier |
| `processed` | Processed | character(1) |  | yes | The document has been processed; default `'N'::bpchar` |
| `c_bankstatementline_uu` | C_BankStatementLine_UU | character varying(36) |  |  | C_BankStatementLine_UU; default `NULL::character varying` |
| `c_depositbatch_id` | Deposit Batch | numeric(10,0) | → [C_DEPOSITBATCH](../../../source/data-model/c/c_depositbatch.md) |  | Deposit Batch; default `NULL::numeric` |

values is given for 4 of 43 rows only: `isactive` (`Y` yes, `N` no); `isreversal` (`Y` yes, `N` no); `ismanual` (`Y` yes, `N` no); `processed` (`Y` yes, `N` no).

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

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | read, update |
| component | `org.adempiere.base.process` | read |
| component | `org.adempiere.ui` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bankstatementline.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
