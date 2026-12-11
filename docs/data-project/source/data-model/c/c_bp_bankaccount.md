---
title: "C_BP_BANKACCOUNT"
order: 28
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9edae1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BP_BANKACCOUNT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BP_BankAccount`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bp_bankaccount_id` | numeric(10,0) | PK | yes | Partner Bank Account |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_bpartner_id` | numeric(10,0) |  | yes | Business Partner | [C_BPARTNER](../../../source/data-model/c/c_bpartner.md) |  |  |
| `c_bank_id` | numeric(10,0) |  |  | Bank | [C_BANK](../../../source/data-model/c/c_bank.md) |  |  |
| `isach` | character(1) |  | yes | ACH |  |  |  |
| `bankaccounttype` | character(1) |  |  | Bank Account Type |  |  |  |
| `routingno` | character varying(20) |  |  | Routing No |  |  |  |
| `accountno` | character varying(20) |  |  | Account No |  |  |  |
| `creditcardtype` | character(1) |  |  | Credit Card |  |  |  |
| `creditcardnumber` | character varying(20) |  |  | Number |  |  |  |
| `creditcardvv` | character varying(4) |  |  | Verification Code |  |  |  |
| `creditcardexpmm` | numeric(10,0) |  |  | Exp. Month |  |  |  |
| `creditcardexpyy` | numeric(10,0) |  |  | Exp. Year |  |  |  |
| `a_name` | character varying(60) |  |  | Account Name |  |  |  |
| `a_street` | character varying(60) |  |  | Account Street |  |  |  |
| `a_city` | character varying(60) |  |  | Account City |  |  |  |
| `a_state` | character varying(40) |  |  | Account State |  |  |  |
| `a_zip` | character varying(20) |  |  | Account Zip/Postal |  |  |  |
| `a_ident_dl` | character varying(20) |  |  | Driver License |  |  |  |
| `a_email` | character varying(60) |  |  | Account EMail |  |  |  |
| `a_ident_ssn` | character varying(20) |  |  | Social Security No |  |  |  |
| `r_avsaddr` | character(1) |  |  | Address verified |  |  |  |
| `r_avszip` | character(1) |  |  | Zip verified |  |  |  |
| `a_country` | character varying(40) |  |  | Account Country |  |  |  |
| `ad_user_id` | numeric(10,0) |  |  | User/Contact | [AD_USER](../../../source/data-model/ad/ad_user.md) |  |  |
| `bpbankacctuse` | character(1) |  |  | Account Usage |  |  |  |
| `c_bp_bankaccount_uu` | character varying(36) |  |  | C_BP_BankAccount_UU |  |  |  |
| `customerpaymentprofileid` | character varying(60) |  |  | Customer Payment Profile ID |  |  |  |
| `c_paymentprocessor_id` | numeric(10,0) |  |  | Payment Processor | [C_PAYMENTPROCESSOR](../../../source/data-model/c/c_paymentprocessor.md) |  |  |
| `iban` | character varying(40) |  |  | IBAN |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.c_bp_bankaccount.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
