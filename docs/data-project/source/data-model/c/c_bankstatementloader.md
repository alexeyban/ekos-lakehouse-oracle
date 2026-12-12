---
title: "C_BANKSTATEMENTLOADER"
order: 22
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ebd3d7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BANKSTATEMENTLOADER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankStatementLoader`, access level 3 - Client - Org.

## Columns

28 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `c_bankstatementloader_id` | Bank Statement Loader | numeric(10,0) | yes | Definition of Bank Statement Loader (SWIFT, OFX) |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `name` | Name | character varying(60) | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  | Optional short description of the record |
| `c_bankaccount_id` | Bank Account | numeric(10,0) | yes | Account at the Bank |
| `stmtloaderclass` | Statement Loader Class | character varying(60) |  | Class name of the bank statement loader |
| `financialinstitutionid` | Financial Institution ID | character varying(20) |  | The ID of the Financial Institution / Bank |
| `branchid` | Branch ID | character varying(20) |  | Bank Branch ID |
| `userid` | User ID | character varying(60) |  | User ID or account number |
| `password` |  | character varying(60) |  | ⚠️ may hold personal data (credential) |
| `pin` | PIN | character varying(20) |  | Personal Identification Number |
| `accountno` | Account No | character varying(20) |  | Account Number |
| `hostaddress` | Host Address | character varying(60) |  | Host Address URL or DNS; ⚠️ may hold personal data (postal address) |
| `hostport` | Host port | numeric(10,0) |  | Host Communication Port |
| `proxyaddress` | Proxy address | character varying(60) |  | Address of your proxy server; ⚠️ may hold personal data (postal address) |
| `proxyport` | Proxy port | numeric(10,0) |  | Port of your proxy server |
| `proxylogon` | Proxy logon | character varying(60) |  | Logon of your proxy server |
| `proxypassword` | Proxy password | character varying(60) |  | Password of your proxy server; ⚠️ may hold personal data (credential) |
| `filename` | File Name | character varying(120) |  | Name of the local file or URL |
| `datelastrun` | Date Last Run | timestamp without time zone |  | Date the process was last run. |
| `dateformat` | Date Format | character varying(20) |  | Date format used in the input format |
| `c_bankstatementloader_uu` | C_BankStatementLoader_UU | character varying(36) |  | C_BankStatementLoader_UU; default `NULL::character varying` |

key is given for 2 of 28 rows only: `c_bankstatementloader_id` (PK); `c_bankaccount_id` (→ [C_BANKACCOUNT](../../../source/data-model/c/c_bankaccount.md)).

values is given for 1 of 28 rows only: `isactive` (`Y` yes, `N` no).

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

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bankstatementloader.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
