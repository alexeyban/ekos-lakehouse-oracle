---
title: "C_PAYMENTPROCESSOR"
order: 122
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.a34a03
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_PAYMENTPROCESSOR

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaymentProcessor`, access level 6 - System - Client.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_paymentprocessor_id` | numeric(10,0) | PK | yes | Payment Processor |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_bankaccount_id` | numeric(10,0) |  |  | Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `ad_sequence_id` | numeric(10,0) |  |  | Sequence | [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) |  |  |
| `payprocessorclass` | character varying(60) |  |  | Payment Processor Class |  |  |  |
| `hostaddress` | character varying(60) |  |  | Host Address |  |  |  |
| `hostport` | numeric(10,0) |  |  | Host port |  |  |  |
| `proxyaddress` | character varying(60) |  |  | Proxy address |  |  |  |
| `proxyport` | numeric(10,0) |  |  | Proxy port |  |  |  |
| `proxylogon` | character varying(60) |  |  | Proxy logon |  |  |  |
| `proxypassword` | character varying(60) |  |  | Proxy password |  |  |  |
| `acceptvisa` | character(1) |  | yes | Accept Visa |  |  |  |
| `acceptmc` | character(1) |  | yes | Accept MasterCard |  |  |  |
| `acceptamex` | character(1) |  | yes | Accept AMEX |  |  |  |
| `acceptdiners` | character(1) |  | yes | Accept Diners |  |  |  |
| `acceptdiscover` | character(1) |  | yes | Accept Discover |  |  |  |
| `acceptcorporate` | character(1) |  | yes | Accept Corporate |  |  |  |
| `acceptcheck` | character(1) |  | yes | Accept Electronic Check |  |  |  |
| `acceptatm` | character(1) |  | yes | Accept ATM |  |  |  |
| `requirevv` | character(1) |  | yes | Require Credit Card Verification Code |  |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `costpertrx` | numeric |  | yes | Cost per transaction |  |  |  |
| `commission` | numeric |  | yes | Commission % |  |  |  |
| `minimumamt` | numeric |  |  | Minimum Amt |  |  |  |
| `acceptdirectdebit` | character(1) |  | yes | Accept Direct Debit |  |  |  |
| `acceptdirectdeposit` | character(1) |  | yes | Accept Direct Deposit |  |  |  |
| `c_paymentprocessor_uu` | character varying(36) |  |  | C_PaymentProcessor_UU |  |  |  |
| `trxtype` | character(1) |  |  | Transaction Type |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_paymentprocessor.c_paymentprocessor_acceptamex_check` | `acceptamex = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentprocessor.c_paymentprocessor_acceptatm_check` | `acceptatm = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentprocessor.c_paymentprocessor_acceptcheck_check` | `acceptcheck = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentprocessor.c_paymentprocessor_acceptcorporate_check` | `acceptcorporate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentprocessor.c_paymentprocessor_acceptdiners_check` | `acceptdiners = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentprocessor.c_paymentprocessor_acceptdiscover_check` | `acceptdiscover = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentprocessor.c_paymentprocessor_acceptmc_check` | `acceptmc = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentprocessor.c_paymentprocessor_acceptvisa_check` | `acceptvisa = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentprocessor.c_paymentprocessor_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_paymentprocessor.c_paymentprocessor_requirevv_check` | `requirevv = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) | c_paymentprocessor.ad_sequence_id → ad_sequence.ad_sequence_id | NO ACTION |
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_paymentprocessor.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_paymentprocessor.c_currency_id → c_currency.c_currency_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_BANKACCOUNT_PROCESSOR](../../../source/data-model/c/c_bankaccount_processor.md) | c_bankaccount_processor.c_paymentprocessor_id → c_paymentprocessor.c_paymentprocessor_id | NO ACTION |
| [C_BP_BANKACCOUNT](../../../source/data-model/c/c_bp_bankaccount.md) | c_bp_bankaccount.c_paymentprocessor_id → c_paymentprocessor.c_paymentprocessor_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_paymentprocessor_id → c_paymentprocessor.c_paymentprocessor_id | NO ACTION |
| [C_PAYMENTBATCH](../../../source/data-model/c/c_paymentbatch.md) | c_paymentbatch.c_paymentprocessor_id → c_paymentprocessor.c_paymentprocessor_id | NO ACTION |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_paymentprocessor_id → c_paymentprocessor.c_paymentprocessor_id | NO ACTION |

```mermaid
erDiagram
  AD_SEQUENCE ||--o{ C_PAYMENTPROCESSOR : ""
  C_BANKACCOUNT ||--o{ C_PAYMENTPROCESSOR : ""
  C_CURRENCY ||--o{ C_PAYMENTPROCESSOR : ""
  C_PAYMENTPROCESSOR ||--o{ C_BANKACCOUNT_PROCESSOR : ""
  C_PAYMENTPROCESSOR ||--o{ C_BP_BANKACCOUNT : ""
  C_PAYMENTPROCESSOR ||--o{ C_PAYMENT : ""
  C_PAYMENTPROCESSOR ||--o{ C_PAYMENTBATCH : ""
  C_PAYMENTPROCESSOR ||--o{ C_PAYMENTTRANSACTION : ""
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
| component | `org.adempiere.base` | read |  |  |

## Schema history

48 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PROXYPASSWORD | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PROXYADDRESS | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.HostAddress.nullable` | unexplained |
| `mandatory_but_nullable` | `columns.HostPort.nullable` | unexplained |

## Notes

<!-- ekos:manual id="table.c_paymentprocessor.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
