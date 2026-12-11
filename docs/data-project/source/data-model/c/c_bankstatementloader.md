---
title: "C_BANKSTATEMENTLOADER"
order: 22
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 1.9e1a43
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# C_BANKSTATEMENTLOADER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankStatementLoader`, access level 3 - Client - Org.

## Columns

| column | type | key | not null | business name | references (code) | nulls | distinct |
|---|---|---|---|---|---|---|---|
| `c_bankstatementloader_id` | numeric(10,0) | PK | yes | Bank Statement Loader |  |  |  |
| `ad_client_id` | numeric(10,0) |  | yes | Tenant |  |  |  |
| `ad_org_id` | numeric(10,0) |  | yes | Organization |  |  |  |
| `isactive` | character(1) |  | yes | Active |  |  |  |
| `created` | timestamp without time zone |  | yes | Created |  |  |  |
| `createdby` | numeric(10,0) |  | yes | Created By |  |  |  |
| `updated` | timestamp without time zone |  | yes | Updated |  |  |  |
| `updatedby` | numeric(10,0) |  | yes | Updated By |  |  |  |
| `name` | character varying(60) |  | yes | Name |  |  |  |
| `description` | character varying(255) |  |  | Description |  |  |  |
| `c_bankaccount_id` | numeric(10,0) |  | yes | Bank Account | [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) |  |  |
| `stmtloaderclass` | character varying(60) |  |  | Statement Loader Class |  |  |  |
| `financialinstitutionid` | character varying(20) |  |  | Financial Institution ID |  |  |  |
| `branchid` | character varying(20) |  |  | Branch ID |  |  |  |
| `userid` | character varying(60) |  |  | User ID |  |  |  |
| `password` | character varying(60) |  |  |  |  |  |  |
| `pin` | character varying(20) |  |  | PIN |  |  |  |
| `accountno` | character varying(20) |  |  | Account No |  |  |  |
| `hostaddress` | character varying(60) |  |  | Host Address |  |  |  |
| `hostport` | numeric(10,0) |  |  | Host port |  |  |  |
| `proxyaddress` | character varying(60) |  |  | Proxy address |  |  |  |
| `proxyport` | numeric(10,0) |  |  | Proxy port |  |  |  |
| `proxylogon` | character varying(60) |  |  | Proxy logon |  |  |  |
| `proxypassword` | character varying(60) |  |  | Proxy password |  |  |  |
| `filename` | character varying(120) |  |  | File Name |  |  |  |
| `datelastrun` | timestamp without time zone |  |  | Date Last Run |  |  |  |
| `dateformat` | character varying(20) |  |  | Date Format |  |  |  |
| `c_bankstatementloader_uu` | character varying(36) |  |  | C_BankStatementLoader_UU |  |  |  |

*references (code)* is the table the application model's code says a column points to; *Keys and references* below lists the constraints the database declares, then the references inferred from code and data. Counts come from the profile; no value is ever shown.

## Check constraints

| name | expression |
|---|---|
| `c_bankstatementloader.c_bankstatementloader_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md) | c_bankstatementloader.c_bankaccount_id → c_bankaccount.c_bankaccount_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  C_BANKACCOUNT ||--o{ C_BANKSTATEMENTLOADER : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

54 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_16_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | STMTLOADERCLASS | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PROXYADDRESS | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_7_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | FINANCIALINSTITUTIONID | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_BANKSTATEMENTLOADER_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PROXYPASSWORD | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_10_tmp | IDEMPIERE-3862 |

## Notes

<!-- ekos:manual id="table.c_bankstatementloader.notes" -->
_Business notes about this table._
<!-- /ekos:manual -->
