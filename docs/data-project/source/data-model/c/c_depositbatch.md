---
title: "C_DEPOSITBATCH"
order: 75
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.c45f10
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_DEPOSITBATCH

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DepositBatch`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `c_bankaccount_id` | numeric(10,0) |  | yes | Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `c_doctype_id` | numeric(10,0) |  | yes | Document Type | [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `createfrom` | character(1) |  |  | Create lines from |  |  |  |
| `datedeposit` | timestamp without time zone |  | yes | Deposit Date |  |  |  |
| `datedoc` | timestamp without time zone |  | yes | Document Date |  |  |  |
| `depositamt` | numeric |  | yes | Deposit Amount |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `docstatus` | character varying(2) |  | yes | Document Status |  |  |  |
| `documentno` | character varying(30) |  | yes | Document No |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `processed` | character(1) |  | yes | Processed |  |  |  |
| `processing` | character(1) |  |  |  |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `c_depositbatch_id` | numeric(10,0) | PK | yes | Deposit Batch |  |  |  |
| `c_depositbatch_uu` | character varying(36) |  |  | C_DepositBatch_UU |  |  |  |
| `docaction` | character(2) |  |  | Document Action |  |  |  |
| `c_currency_id` | numeric(10,0) |  | yes | Currency | [C_CURRENCY](../../../source/data-model/c/c_currency.md) |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_depositbatch.x_depositbatch_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `c_depositbatch.x_depositbatch_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_depositbatch.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |
| [C_CURRENCY](../../../source/data-model/c/c_currency.md) | c_depositbatch.c_currency_id → c_currency.c_currency_id | NO ACTION |
| [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | c_depositbatch.c_doctype_id → c_doctype.c_doctype_id | NO ACTION |

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [C_BANKSTATEMENTLINE](../../../source/data-model/c/c_bankstatementline.md) | c_bankstatementline.c_depositbatch_id → c_depositbatch.c_depositbatch_id | NO ACTION |
| [C_DEPOSITBATCHLINE](../../../source/data-model/c/c_depositbatchline.md) | c_depositbatchline.c_depositbatch_id → c_depositbatch.c_depositbatch_id | NO ACTION |
| [C_PAYMENT](../../../source/data-model/c/c_payment.md) | c_payment.c_depositbatch_id → c_depositbatch.c_depositbatch_id | NO ACTION |

```mermaid
erDiagram
  C_BANKACCOUNT ||--o{ C_DEPOSITBATCH : ""
  C_CURRENCY ||--o{ C_DEPOSITBATCH : ""
  C_DEPOSITBATCH ||--o{ C_BANKSTATEMENTLINE : ""
  C_DEPOSITBATCH ||--o{ C_DEPOSITBATCHLINE : ""
  C_DEPOSITBATCH ||--o{ C_PAYMENT : ""
  C_DOCTYPE ||--o{ C_DEPOSITBATCH : ""
```

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared | observed | window |
|---|---|---|---|---|
| component | `org.adempiere.base` | update |  |  |
| component | `org.adempiere.base.callout` | read |  |  |
| component | `org.adempiere.ui` | read |  |  |

## Schema history

44 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2024-04-30T12:00 | iD12 | `add_column` | DocAction | IDEMPERIE-5329 |
| 2024-04-30T12:00 | iD12 | `add_constraint` |  | IDEMPERIE-5329 |
| 2024-04-30T12:00 | iD12 | `modify_column` | C_Currency_ID | IDEMPERIE-5329 |
| 2024-04-30T12:00 | iD12 | `add_column` | DocAction | IDEMPERIE-5329 |
| 2024-04-30T12:00 | iD12 | `add_constraint` |  | IDEMPERIE-5329 |
| 2024-04-30T12:00 | iD12 | `modify_column` | C_Currency_ID | IDEMPERIE-5329 |
| 2024-04-30T12:00 | iD12 | `add_column` | C_Currency_ID | IDEMPERIE-5329 |
| 2024-04-30T12:00 | iD12 | `add_column` | C_Currency_ID | IDEMPERIE-5329 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DOCSTATUS | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_DEPOSITBATCH_UU | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_depositbatch.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
