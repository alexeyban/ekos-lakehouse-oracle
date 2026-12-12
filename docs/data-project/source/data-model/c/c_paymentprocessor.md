---
title: "C_PAYMENTPROCESSOR"
order: 122
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.53b27a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_PAYMENTPROCESSOR

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_PaymentProcessor`, access level 6 - System - Client.

## Columns

36 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_paymentprocessor_id` | Payment Processor | numeric(10,0) | PK | yes |  | Payment processor for electronic payments |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `name` | Name | character varying(60) |  | yes |  | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  | Account at the Bank |
| `ad_sequence_id` | Sequence | numeric(10,0) | → [AD_SEQUENCE](../../../source/data-model/ad/ad_sequence.md) |  |  | Document Sequence |
| `payprocessorclass` | Payment Processor Class | character varying(60) |  |  |  | Payment Processor Java Class |
| `hostaddress` | Host Address | character varying(60) |  |  |  | Host Address URL or DNS; ⚠️ may hold personal data (postal address) |
| `hostport` | Host port | numeric(10,0) |  |  |  | Host Communication Port |
| `proxyaddress` | Proxy address | character varying(60) |  |  |  | Address of your proxy server; ⚠️ may hold personal data (postal address) |
| `proxyport` | Proxy port | numeric(10,0) |  |  |  | Port of your proxy server |
| `proxylogon` | Proxy logon | character varying(60) |  |  |  | Logon of your proxy server |
| `proxypassword` | Proxy password | character varying(60) |  |  |  | Password of your proxy server; ⚠️ may hold personal data (credential) |
| `acceptvisa` | Accept Visa | character(1) |  | yes | `Y` yes, `N` no | Accept Visa Cards; default `'Y'::bpchar` |
| `acceptmc` | Accept MasterCard | character(1) |  | yes | `Y` yes, `N` no | Accept Master Card; default `'Y'::bpchar` |
| `acceptamex` | Accept AMEX | character(1) |  | yes | `Y` yes, `N` no | Accept American Express Card; default `'Y'::bpchar` |
| `acceptdiners` | Accept Diners | character(1) |  | yes | `Y` yes, `N` no | Accept Diner&#039;s Club; default `'Y'::bpchar` |
| `acceptdiscover` | Accept Discover | character(1) |  | yes | `Y` yes, `N` no | Accept Discover Card; default `'Y'::bpchar` |
| `acceptcorporate` | Accept Corporate | character(1) |  | yes | `Y` yes, `N` no | Accept Corporate Purchase Cards; default `'Y'::bpchar` |
| `acceptcheck` | Accept Electronic Check | character(1) |  | yes | `Y` yes, `N` no | Accept ECheck (Electronic Checks); default `'Y'::bpchar` |
| `acceptatm` | Accept ATM | character(1) |  | yes | `Y` yes, `N` no | Accept Bank ATM Card; default `'Y'::bpchar` |
| `requirevv` | Require Credit Card Verification Code | character(1) |  | yes | `Y` yes, `N` no | Require 3/4 digit Credit Verification Code; default `'N'::bpchar` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record |
| `costpertrx` | Cost per transaction | numeric |  | yes |  | Fixed cost per transaction; default `0` |
| `commission` | Commission % | numeric |  | yes |  | Commission stated as a percentage |
| `minimumamt` | Minimum Amt | numeric |  |  |  | Minimum Amount in Document Currency; default `0` |
| `acceptdirectdebit` | Accept Direct Debit | character(1) |  | yes | `Y` yes, `N` no | Accept Direct Debits (vendor initiated); default `'N'::bpchar` |
| `acceptdirectdeposit` | Accept Direct Deposit | character(1) |  | yes | `Y` yes, `N` no | Accept Direct Deposit (payee initiated); default `'N'::bpchar` |
| `c_paymentprocessor_uu` | C_PaymentProcessor_UU | character varying(36) |  |  |  | C_PaymentProcessor_UU; default `NULL::character varying` |
| `trxtype` | Transaction Type | character(1) |  |  | `A` Authorization, `C` Credit (Payment), `D` Delayed Capture, [3 more](#codes) | Type of credit card transaction; default `NULL::bpchar` |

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

## Codes

The values the application's code names for 1 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `TRXTYPE` | `A` | Authorization |
| `TRXTYPE` | `C` | Credit (Payment) |
| `TRXTYPE` | `D` | Delayed Capture |
| `TRXTYPE` | `F` | Voice Authorization |
| `TRXTYPE` | `S` | Sales |
| `TRXTYPE` | `V` | Void |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_paymentprocessor.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
