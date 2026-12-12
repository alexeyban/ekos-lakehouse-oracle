---
title: "C_POSPAYMENT"
order: 136
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.93cb89
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_POSPAYMENT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_POSPayment`, access level 3 - Client - Org.

## Columns

30 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `accountno` | Account No | character varying(20) |  |  |  | Account Number; default `NULL::character varying` |
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `a_name` | Account Name | character varying(60) |  |  |  | Name on Credit Card or Account holder; default `NULL::character varying` |
| `checkno` | Check No | character varying(20) |  |  |  | Check Number; default `NULL::character varying` |
| `checkstatus` | Check Status | character(1) |  |  | `C` Charged, `D` Delayed, `P` Replaced, [2 more](#codes) | Check Status; default `NULL::bpchar` |
| `c_order_id` | Order | numeric(10,0) | → [C_ORDER](../../../source/data-model/c/c_order.md) | yes |  | Order |
| `c_payment_id` | Payment | numeric(10,0) | → [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  | Payment identifier; default `NULL::numeric` |
| `c_pospayment_id` | POS Payment | numeric(10,0) | PK | yes |  | POS Payment |
| `c_pospayment_uu` | C_POSPayment_UU | character varying(36) |  |  |  | C_POSPayment_UU; default `NULL::character varying` |
| `c_postendertype_id` | POS Tender Type | numeric(10,0) | → [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) | yes |  | POS Tender Type |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `creditcardnumber` | Number | character varying(20) |  |  |  | Credit Card Number; ⚠️ may hold personal data (payment card); default `NULL::character varying` |
| `creditcardtype` | Credit Card | character(1) |  |  | `A` Amex, `C` ATM, `D` Diners, [4 more](#codes) | Credit Card (Visa, MC, AmEx); ⚠️ may hold personal data (payment card); default `NULL::bpchar` |
| `datepromised` | Date Promised | timestamp without time zone |  |  |  | Date Order was promised |
| `depositgroup` | Deposit Group | character varying(20) |  |  |  | Deposit Group; default `NULL::character varying` |
| `help` | Comment/Help | character varying(2000) |  |  |  | Comment or Hint; default `NULL::character varying` |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `ispostdated` | Post Dated | character(1) |  | yes | `Y` yes, `N` no | Post Dated; default `'N'::bpchar` |
| `micr` | Micr | character varying(20) |  |  |  | Combination of routing no, account and check no; default `NULL::character varying` |
| `payamt` | Payment amount | numeric |  | yes |  | Amount being paid |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `routingno` | Routing No | character varying(20) |  |  |  | Bank Routing Number; default `NULL::character varying` |
| `tendertype` | Tender type | character(1) |  |  | `A` Direct Deposit, `C` Credit Card, `D` Direct Debit, [3 more](#codes) | Method of Payment; default `NULL::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `voiceauthcode` | Voice authorization code | character varying(20) |  |  |  | Voice Authorization Code from credit card company; default `NULL::character varying` |
| `iban` | IBAN | character varying(40) |  |  |  | International Bank Account Number; ⚠️ may hold personal data (bank account); default `NULL::character varying` |
| `swiftcode` | Swift code | character varying(20) |  |  |  | Swift Code or BIC; default `NULL::character varying` |

## Check constraints

| name | expression |
|---|---|
| `c_pospayment.c_pospayment_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_pospayment.c_pospayment_ispostdated_check` | `ispostdated = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_pospayment.c_pospayment_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_ORDER](../../../source/data-model/c/c_order.md) | c_pospayment.c_order_id → c_order.c_order_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_pospayment.c_payment_id → c_payment.c_payment_id | NO ACTION |
| [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) | c_pospayment.c_postendertype_id → c_postendertype.c_postendertype_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_ORDER ||--o{ C_POSPAYMENT : ""
  C_PAYMENT ||--o{ C_POSPAYMENT : ""
  C_POSTENDERTYPE ||--o{ C_POSPAYMENT : ""
```

## Codes

The values the application's code names for 3 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `CHECKSTATUS` | `C` | Charged |
| `CHECKSTATUS` | `D` | Delayed |
| `CHECKSTATUS` | `P` | Replaced |
| `CHECKSTATUS` | `R` | Received |
| `CHECKSTATUS` | `T` | Returned |
| `CREDITCARDTYPE` | `A` | Amex |
| `CREDITCARDTYPE` | `C` | ATM |
| `CREDITCARDTYPE` | `D` | Diners |
| `CREDITCARDTYPE` | `M` | MasterCard |
| `CREDITCARDTYPE` | `N` | Discover |
| `CREDITCARDTYPE` | `P` | Purchase Card |
| `CREDITCARDTYPE` | `V` | Visa |
| `TENDERTYPE` | `A` | Direct Deposit |
| `TENDERTYPE` | `C` | Credit Card |
| `TENDERTYPE` | `D` | Direct Debit |
| `TENDERTYPE` | `K` | Check |
| `TENDERTYPE` | `T` | Account |
| `TENDERTYPE` | `X` | Cash |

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

52 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | MICR | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VOICEAUTHCODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | ROUTINGNO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | SWIFTCODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | IBAN | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_pospayment.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
