---
title: "C_BANKSTATEMENTMATCHER"
order: 23
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.450685
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# C_BANKSTATEMENTMATCHER

Area [C](../../../source/data-model/c/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_C_BankStatementMatcher`, access level 2 - Client.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `c_bankstatementmatcher_id` | Bank Statement Matcher | numeric(10,0) | yes | Algorithm to match Bank Statement Info to Business Partners, Invoices and Payments |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `isactive` | Active | character(1) | yes | The record is active in the system; default `'Y'::bpchar` |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `now()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `now()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `name` | Name | character varying(60) | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  | Optional short description of the record |
| `classname` | Classname | character varying(60) | yes | Java Classname; ⚠️ may hold personal data (national id) |
| `seqno` | Sequence | numeric(10,0) | yes | Method of ordering records; lowest number comes first |
| `c_bankstatementmatcher_uu` | C_BankStatementMatcher_UU | character varying(36) |  | C_BankStatementMatcher_UU; default `NULL::character varying` |

key is given for 1 of 13 rows only: `c_bankstatementmatcher_id` (PK).

values is given for 1 of 13 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `c_bankstatementmatcher.c_bankstatementmatcher_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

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

20 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2026-01-13T07:07 | iD13 | `modify_column` | Classname | IDEMPIERE-6815 |
| 2026-01-13T07:07 | iD13 | `modify_column` | Classname | IDEMPIERE-6815 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CLASSNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CLASSNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | CLASSNAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | C_BANKSTATEMENTMATCHER_UU | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.c_bankstatementmatcher.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
