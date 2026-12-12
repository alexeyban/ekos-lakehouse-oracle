---
title: "A_FUNDINGMODE"
order: 37
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.489165
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_FUNDINGMODE

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_FundingMode`, access level 7 - System - Client - Org.

## Columns

12 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | notes |
|---|---|---|---|---|
| `a_fundingmode_id` | Asset Funding Mode | numeric(10,0) | yes | Asset Funding Mode |
| `ad_client_id` | Tenant | numeric(10,0) | yes | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes | Organizational entity within tenant |
| `created` | Created | timestamp without time zone | yes | Date this record was created; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes | User who created this records |
| `isactive` | Active | character(1) | yes | The record is active in the system; default `'Y'::bpchar` |
| `updated` | Updated | timestamp without time zone | yes | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes | User who updated this records |
| `value` | Search Key | character varying(30) | yes | Search key for the record in the format required - must be unique |
| `name` | Name | character varying(60) | yes | Alphanumeric identifier of the entity |
| `description` | Description | character varying(255) |  | Optional short description of the record; default `NULL::character varying` |
| `a_fundingmode_uu` | A_FundingMode_UU | character varying(36) |  | A_FundingMode_UU; default `NULL::character varying` |

key is given for 1 of 12 rows only: `a_fundingmode_id` (PK).

values is given for 1 of 12 rows only: `isactive` (`Y` yes, `N` no).

## Check constraints

| name | expression |
|---|---|
| `a_fundingmode.a_fundingmode_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_DEPRECIATION_WORKFILE](../../../source/data-model/a/a_depreciation_workfile.md) | a_depreciation_workfile.a_fundingmode_id → a_fundingmode.a_fundingmode_id | NO ACTION |
| [A_FUNDINGMODE_ACCT](../../../source/data-model/a/a_fundingmode_acct.md) | a_fundingmode_acct.a_fundingmode_id → a_fundingmode.a_fundingmode_id | NO ACTION |

```mermaid
erDiagram
  A_FUNDINGMODE ||--o{ A_DEPRECIATION_WORKFILE : ""
  A_FUNDINGMODE ||--o{ A_FUNDINGMODE_ACCT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

26 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | NAME | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | VALUE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_FUNDINGMODE_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_fundingmode.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
