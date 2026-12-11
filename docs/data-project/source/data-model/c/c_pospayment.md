---
title: "C_POSPAYMENT"
order: 136
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.cc803f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_POSPAYMENT

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_POSPayment`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `accountno` | character varying(20) |  |  | Account No |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `a_name` | character varying(60) |  |  | Account Name |  |  |  |
| `checkno` | character varying(20) |  |  | Check No |  |  |  |
| `checkstatus` | character(1) |  |  | Check Status |  |  |  |
| `c_order_id` | numeric(10,0) |  | yes | Order | [C_ORDER](../../../source/data-model/c/c_order.md) |  |  |
| `c_payment_id` | numeric(10,0) |  |  | Payment | [C_PAYMENT](../../../source/data-model/c/c_payment.md) |  |  |
| `c_pospayment_id` | numeric(10,0) | PK | yes | POS Payment |  |  |  |
| `c_pospayment_uu` | character varying(36) |  |  | C_POSPayment_UU |  |  |  |
| `c_postendertype_id` | numeric(10,0) |  | yes | POS Tender Type | [C_POSTENDERTYPE](../../../source/data-model/c/c_postendertype.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `creditcardnumber` | character varying(20) |  |  | Number |  |  |  |
| `creditcardtype` | character(1) |  |  | Credit Card |  |  |  |
| `datepromised` | timestamp without time zone |  |  | Date Promised |  |  |  |
| `depositgroup` | character varying(20) |  |  | Deposit Group |  |  |  |
| `help` | character varying(2000) |  |  | Comment/Help |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `ispostdated` | character(1) |  | yes | Post Dated |  |  |  |
| `micr` | character varying(20) |  |  | Micr |  |  |  |
| `payamt` | numeric |  | yes | Payment amount |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `routingno` | character varying(20) |  |  | Routing No |  |  |  |
| `tendertype` | character(1) |  |  | Tender type |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `voiceauthcode` | character varying(20) |  |  | Voice authorization code |  |  |  |
| `iban` | character varying(40) |  |  | IBAN |  |  |  |
| `swiftcode` | character varying(20) |  |  | Swift code |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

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

## Notes

<!-- ekos:manual id="table.c_pospayment.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
