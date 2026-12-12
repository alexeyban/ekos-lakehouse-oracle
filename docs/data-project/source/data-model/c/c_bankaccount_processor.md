---
title: "C_BANKACCOUNT_PROCESSOR"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.4ba205
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BANKACCOUNT_PROCESSOR

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankAccount_Processor`, access level 3 - Client - Org.

## Columns

27 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | PK → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | yes |  | Account at the Bank |
| `c_bankaccount_processor_uu` | C_BankAccount_Processor_UU | character varying(36) |  |  |  | C_BankAccount_Processor_UU; default `NULL::character varying` |
| `c_paymentprocessor_id` | Payment Processor | numeric(10,0) | PK → [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) | yes |  | Payment processor for electronic payments |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `acceptamex` | Accept AMEX | character(1) |  | yes | `Y` yes, `N` no | Accept American Express Card; default `'N'::bpchar` |
| `acceptatm` | Accept ATM | character(1) |  | yes | `Y` yes, `N` no | Accept Bank ATM Card; default `'N'::bpchar` |
| `acceptcheck` | Accept Electronic Check | character(1) |  | yes | `Y` yes, `N` no | Accept ECheck (Electronic Checks); default `'N'::bpchar` |
| `acceptcorporate` | Accept Corporate | character(1) |  | yes | `Y` yes, `N` no | Accept Corporate Purchase Cards; default `'N'::bpchar` |
| `acceptdiners` | Accept Diners | character(1) |  | yes | `Y` yes, `N` no | Accept Diner&#039;s Club; default `'N'::bpchar` |
| `acceptdirectdebit` | Accept Direct Debit | character(1) |  | yes | `Y` yes, `N` no | Accept Direct Debits (vendor initiated); default `'N'::bpchar` |
| `acceptdirectdeposit` | Accept Direct Deposit | character(1) |  | yes | `Y` yes, `N` no | Accept Direct Deposit (payee initiated); default `'N'::bpchar` |
| `acceptdiscover` | Accept Discover | character(1) |  | yes | `Y` yes, `N` no | Accept Discover Card; default `'N'::bpchar` |
| `acceptmc` | Accept MasterCard | character(1) |  | yes | `Y` yes, `N` no | Accept Master Card; default `'N'::bpchar` |
| `acceptvisa` | Accept Visa | character(1) |  | yes | `Y` yes, `N` no | Accept Visa Cards; default `'N'::bpchar` |
| `partnerid` | Partner ID | character varying(60) |  |  |  | Partner ID or Account for the Payment Processor; default `NULL::character varying` |
| `vendorid` | Vendor ID | character varying(60) |  |  |  | Vendor ID for the Payment Processor; default `NULL::character varying` |
| `userid` | User ID | character varying(100) |  | yes |  | User ID or account number; default `NULL::character varying` |
| `password` |  | character varying(60) |  | yes |  | ⚠️ may hold personal data (credential); default `NULL::character varying` |
| `minimumamt` | Minimum Amt | numeric |  |  |  | Minimum Amount in Document Currency |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  | The Currency for this record; default `NULL::numeric` |
| `requirevv` | Require Credit Card Verification Code | character(1) |  | yes | `Y` yes, `N` no | Require 3/4 digit Credit Verification Code; default `'N'::bpchar` |

## Check constraints

| name | expression |
|---|---|
| `c_bankaccount_processor.c_bankaccount_processor_acceptamex_check` | `acceptamex = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_acceptatm_check` | `acceptatm = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_acceptcheck_check` | `acceptcheck = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_acceptcorporate_check` | `acceptcorporate = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_acceptdiners_check` | `acceptdiners = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_acceptdirectdebit_check` | `acceptdirectdebit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_acceptdirectdeposit_check` | `acceptdirectdeposit = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_acceptdiscover_check` | `acceptdiscover = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_acceptmc_check` | `acceptmc = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_acceptvisa_check` | `acceptvisa = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bankaccount_processor.c_bankaccount_processor_requirevv_check` | `requirevv = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_bankaccount_processor.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_bankaccount_processor.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) | c_bankaccount_processor.c_paymentprocessor_id → c_paymentprocessor.c_paymentprocessor_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_BANKACCOUNT ||--o{ C_BANKACCOUNT_PROCESSOR : ""
  C_CURRENCY ||--o{ C_BANKACCOUNT_PROCESSOR : ""
  C_PAYMENTPROCESSOR ||--o{ C_BANKACCOUNT_PROCESSOR : ""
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

101 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | USERID | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PASSWORD | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_BANKACCOUNT_PROCESSOR_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_5_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PARTNERID | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bankaccount_processor.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
