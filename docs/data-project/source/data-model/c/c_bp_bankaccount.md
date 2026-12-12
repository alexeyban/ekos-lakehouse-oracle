---
title: "C_BP_BANKACCOUNT"
order: 28
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.55152d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BP_BANKACCOUNT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BP_BankAccount`, access level 3 - Client - Org.

## Columns

36 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `c_bp_bankaccount_id` | Partner Bank Account | numeric(10,0) | PK | yes |  | Bank Account of the Business Partner |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `now()` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `now()` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_bpartner_id` | Business Partner | numeric(10,0) | → [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | yes |  | Identifies a Business Partner |
| `c_bank_id` | Bank | numeric(10,0) | → [C_BANK](../../../source/data-model/c/c_bank.md) |  |  | Bank |
| `isach` | ACH | character(1) |  | yes | `Y` yes, `N` no | Automatic Clearing House; default `'N'::bpchar` |
| `bankaccounttype` | Bank Account Type | character(1) |  |  | `B` Cash, `C` Checking, `D` Card, [1 more](#codes) | Bank Account Type |
| `routingno` | Routing No | character varying(20) |  |  |  | Bank Routing Number |
| `accountno` | Account No | character varying(20) |  |  |  | Account Number |
| `creditcardtype` | Credit Card | character(1) |  |  | `A` Amex, `C` ATM, `D` Diners, [4 more](#codes) | Credit Card (Visa, MC, AmEx); ⚠️ may hold personal data (payment card) |
| `creditcardnumber` | Number | character varying(20) |  |  |  | Credit Card Number; ⚠️ may hold personal data (payment card) |
| `creditcardvv` | Verification Code | character varying(4) |  |  |  | Credit Card Verification code on credit card; ⚠️ may hold personal data (payment card) |
| `creditcardexpmm` | Exp. Month | numeric(10,0) |  |  |  | Expiry Month; ⚠️ may hold personal data (payment card) |
| `creditcardexpyy` | Exp. Year | numeric(10,0) |  |  |  | Expiry Year; ⚠️ may hold personal data (payment card) |
| `a_name` | Account Name | character varying(60) |  |  |  | Name on Credit Card or Account holder |
| `a_street` | Account Street | character varying(60) |  |  |  | Street address of the Credit Card or Account holder; ⚠️ may hold personal data (postal address) |
| `a_city` | Account City | character varying(60) |  |  |  | City or the Credit Card or Account Holder |
| `a_state` | Account State | character varying(40) |  |  |  | State of the Credit Card or Account holder |
| `a_zip` | Account Zip/Postal | character varying(20) |  |  |  | Zip Code of the Credit Card or Account Holder |
| `a_ident_dl` | Driver License | character varying(20) |  |  |  | Payment Identification - Driver License |
| `a_email` | Account EMail | character varying(60) |  |  |  | Email Address; ⚠️ may hold personal data (email) |
| `a_ident_ssn` | Social Security No | character varying(20) |  |  |  | Payment Identification - Social Security No; ⚠️ may hold personal data (national id) |
| `r_avsaddr` | Address verified | character(1) |  |  | `N` No Match, `X` Unavailable, `Y` Match | This address has been verified |
| `r_avszip` | Zip verified | character(1) |  |  | `N` No Match, `X` Unavailable, `Y` Match | The Zip Code has been verified |
| `a_country` | Account Country | character varying(40) |  |  |  | Country |
| `ad_user_id` | User/Contact | numeric(10,0) | → [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  | User within the system - Internal or Business Partner Contact |
| `bpbankacctuse` | Account Usage | character(1) |  |  | `B` Both, `D` Direct Debit, `N` None, [1 more](#codes) | Business Partner Bank Account usage |
| `c_bp_bankaccount_uu` | C_BP_BankAccount_UU | character varying(36) |  |  |  | C_BP_BankAccount_UU; default `NULL::character varying` |
| `customerpaymentprofileid` | Customer Payment Profile ID | character varying(60) |  |  |  | Customer Payment Profile ID; default `NULL::character varying` |
| `c_paymentprocessor_id` | Payment Processor | numeric(10,0) | → [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) |  |  | Payment processor for electronic payments; default `NULL::numeric` |
| `iban` | IBAN | character varying(40) |  |  |  | International Bank Account Number; ⚠️ may hold personal data (bank account); default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_bp_bankaccount.c_bp_bankaccount_isach_check` | `isach = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_bp_bankaccount.c_bp_bankaccount_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [AD_USER](../../../source/data-model/ad/ad_user.md) | c_bp_bankaccount.ad_user_id → ad_user.ad_user_id | NO ACTION |
| [C_BANK](../../../source/data-model/c/c_bank.md) | c_bp_bankaccount.c_bank_id → c_bank.c_bank_id | SET NULL |
| [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) | c_bp_bankaccount.c_bpartner_id → c_bpartner.c_bpartner_id | CASCADE |
| [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) | c_bp_bankaccount.c_paymentprocessor_id → c_paymentprocessor.c_paymentprocessor_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_bp_bankaccount_id → c_bp_bankaccount.c_bp_bankaccount_id | SET NULL |
| [C_PAYMENTTRANSACTION](../../../source/data-model/c/c_paymenttransaction.md) | c_paymenttransaction.c_bp_bankaccount_id → c_bp_bankaccount.c_bp_bankaccount_id | NO ACTION |
| [C_PAYSELECTIONCHECK](../../../source/data-model/c/c_payselectioncheck.md) | c_payselectioncheck.c_bp_bankaccount_id → c_bp_bankaccount.c_bp_bankaccount_id | NO ACTION |
| [HR_MOVEMENT](../../../source/data-model/hr/hr_movement.md) | hr_movement.c_bp_bankaccount_id → c_bp_bankaccount.c_bp_bankaccount_id | NO ACTION |

```mermaid
erDiagram
  AD_USER ||--o{ C_BP_BANKACCOUNT : ""
  C_BANK ||--o{ C_BP_BANKACCOUNT : ""
  C_BPARTNER ||--o{ C_BP_BANKACCOUNT : ""
  C_BP_BANKACCOUNT ||--o{ C_PAYMENT : ""
  C_BP_BANKACCOUNT ||--o{ C_PAYMENTTRANSACTION : ""
  C_BP_BANKACCOUNT ||--o{ C_PAYSELECTIONCHECK : ""
  C_BP_BANKACCOUNT ||--o{ HR_MOVEMENT : ""
  C_PAYMENTPROCESSOR ||--o{ C_BP_BANKACCOUNT : ""
```

## Codes

The values the application's code names for 5 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `BANKACCOUNTTYPE` | `B` | Cash |
| `BANKACCOUNTTYPE` | `C` | Checking |
| `BANKACCOUNTTYPE` | `D` | Card |
| `BANKACCOUNTTYPE` | `S` | Savings |
| `BPBANKACCTUSE` | `B` | Both |
| `BPBANKACCTUSE` | `D` | Direct Debit |
| `BPBANKACCTUSE` | `N` | None |
| `BPBANKACCTUSE` | `T` | Direct Deposit |
| `CREDITCARDTYPE` | `A` | Amex |
| `CREDITCARDTYPE` | `C` | ATM |
| `CREDITCARDTYPE` | `D` | Diners |
| `CREDITCARDTYPE` | `M` | MasterCard |
| `CREDITCARDTYPE` | `N` | Discover |
| `CREDITCARDTYPE` | `P` | Purchase Card |
| `CREDITCARDTYPE` | `V` | Visa |
| `R_AVSADDR` | `N` | No Match |
| `R_AVSADDR` | `X` | Unavailable |
| `R_AVSADDR` | `Y` | Match |
| `R_AVSZIP` | `N` | No Match |
| `R_AVSZIP` | `X` | Unavailable |
| `R_AVSZIP` | `Y` | Match |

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

## Schema history

58 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ZIP | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_6_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_IDENT_SSN | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_12_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ACCOUNTNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_8_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `mandatory_but_nullable` | `columns.A_Name.nullable` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bp_bankaccount.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
