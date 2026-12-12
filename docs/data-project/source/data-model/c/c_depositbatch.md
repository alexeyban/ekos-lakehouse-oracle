---
title: "C_DEPOSITBATCH"
order: 75
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.147380
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_DEPOSITBATCH

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_DepositBatch`, access level 3 - Client - Org.

## Columns

22 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | key | required | values | notes |
|---|---|---|---|---|---|---|
| `ad_client_id` | Tenant | numeric(10,0) |  | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) |  | yes |  | Organizational entity within tenant |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | → [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | yes |  | Account at the Bank |
| `c_doctype_id` | Document Type | numeric(10,0) | → [C_DOCTYPE](../../../source/data-model/c/c_doctype.md) | yes |  | Document type or rules |
| `created` | Created | timestamp without time zone |  | yes |  | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) |  | yes |  | User who created this records |
| `createfrom` | Create lines from | character(1) |  |  |  | Process which will generate a new document lines based on an existing document; default `NULL::bpchar` |
| `datedeposit` | Deposit Date | timestamp without time zone |  | yes |  | Deposit Date |
| `datedoc` | Document Date | timestamp without time zone |  | yes |  | Date of the Document |
| `depositamt` | Deposit Amount | numeric |  | yes |  | Deposit Amount |
| `description` | Description | character varying(255) |  |  |  | Optional short description of the record; default `NULL::character varying` |
| `docstatus` | Document Status | character varying(2) |  | yes | `??` Unknown, `AP` Approved, `CL` Closed, [9 more](#codes) | The current status of the document; default `'DR'::character varying` |
| `documentno` | Document No | character varying(30) |  | yes |  | Document sequence number of the document |
| `isactive` | Active | character(1) |  | yes | `Y` yes, `N` no | The record is active in the system; default `'Y'::bpchar` |
| `processed` | Processed | character(1) |  | yes | `Y` yes, `N` no | The document has been processed |
| `processing` |  | character(1) |  |  |  | default `NULL::bpchar` |
| `updated` | Updated | timestamp without time zone |  | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) |  | yes |  | User who updated this records |
| `c_depositbatch_id` | Deposit Batch | numeric(10,0) | PK | yes |  | Deposit Batch |
| `c_depositbatch_uu` | C_DepositBatch_UU | character varying(36) |  |  |  | C_DepositBatch_UU; default `NULL::character varying` |
| `docaction` | Document Action | character(2) |  |  | `--` &lt;None&gt;, `AP` Approve, `CL` Close, [11 more](#codes) | The targeted status of the document; default `'CO'::bpchar` |
| `c_currency_id` | Currency | numeric(10,0) | → [C_CURRENCY](../../../source/data-model/c/c_currency.md) | yes |  | The Currency for this record; default `NULL::numeric` |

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

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `DOCACTION` | `--` | &lt;None&gt; |
| `DOCACTION` | `AP` | Approve |
| `DOCACTION` | `CL` | Close |
| `DOCACTION` | `CO` | Complete |
| `DOCACTION` | `IN` | Invalidate |
| `DOCACTION` | `PO` | Post |
| `DOCACTION` | `PR` | Prepare |
| `DOCACTION` | `RA` | Reverse - Accrual |
| `DOCACTION` | `RC` | Reverse - Correct |
| `DOCACTION` | `RE` | Re-activate |
| `DOCACTION` | `RJ` | Reject |
| `DOCACTION` | `VO` | Void |
| `DOCACTION` | `WC` | Wait Complete |
| `DOCACTION` | `XL` | Unlock |
| `DOCSTATUS` | `??` | Unknown |
| `DOCSTATUS` | `AP` | Approved |
| `DOCSTATUS` | `CL` | Closed |
| `DOCSTATUS` | `CO` | Completed |
| `DOCSTATUS` | `DR` | Drafted |
| `DOCSTATUS` | `IN` | Invalid |
| `DOCSTATUS` | `IP` | In Progress |
| `DOCSTATUS` | `NA` | Not Approved |
| `DOCSTATUS` | `RE` | Reversed |
| `DOCSTATUS` | `VO` | Voided |
| `DOCSTATUS` | `WC` | Waiting Confirmation |
| `DOCSTATUS` | `WP` | Waiting Payment |

## How it changes

- updates: **raw_sql_skips_updated**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 1 citation(s)
- status: **hypothesis**

## Writers and readers

_Declared by code only: no usage statistics were read for this source, so a writer outside the code would not show here._

| actor | name | declared |
|---|---|---|
| component | `org.adempiere.base` | update |
| component | `org.adempiere.base.callout` | read |
| component | `org.adempiere.ui` | read |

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_depositbatch.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
