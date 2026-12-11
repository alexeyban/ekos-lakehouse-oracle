---
title: "C_BANKACCOUNT_PROCESSOR"
order: 19
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.caa073
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BANKACCOUNT_PROCESSOR

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankAccount_Processor`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_bankaccount_id` | numeric(10,0) | PK | yes | Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `c_bankaccount_processor_uu` | character varying(36) |  |  | C_BankAccount_Processor_UU |  |  |  |
| `c_paymentprocessor_id` | numeric(10,0) | PK | yes | Payment Processor | [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `acceptamex` | character(1) |  | yes | Accept AMEX |  |  |  |
| `acceptatm` | character(1) |  | yes | Accept ATM |  |  |  |
| `acceptcheck` | character(1) |  | yes | Accept Electronic Check |  |  |  |
| `acceptcorporate` | character(1) |  | yes | Accept Corporate |  |  |  |
| `acceptdiners` | character(1) |  | yes | Accept Diners |  |  |  |
| `acceptdirectdebit` | character(1) |  | yes | Accept Direct Debit |  |  |  |
| `acceptdirectdeposit` | character(1) |  | yes | Accept Direct Deposit |  |  |  |
| `acceptdiscover` | character(1) |  | yes | Accept Discover |  |  |  |
| `acceptmc` | character(1) |  | yes | Accept MasterCard |  |  |  |
| `acceptvisa` | character(1) |  | yes | Accept Visa |  |  |  |
| `partnerid` | character varying(60) |  |  | Partner ID |  |  |  |
| `vendorid` | character varying(60) |  |  | Vendor ID |  |  |  |
| `userid` | character varying(100) |  | yes | User ID |  |  |  |
| `password` | character varying(60) |  | yes |  |  |  |  |
| `minimumamt` | numeric |  |  | Minimum Amt |  |  |  |
| `c_currency_id` | numeric(10,0) |  |  | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |
| `requirevv` | character(1) |  | yes | Require Credit Card Verification Code |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.c_bankaccount_processor.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
