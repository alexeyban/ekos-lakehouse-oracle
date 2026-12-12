---
title: "A_DEPRECIATION_TABLE_HEADER"
order: 35
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.5f15e9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_DEPRECIATION_TABLE_HEADER

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Depreciation_Table_Header`, access level 7 - System - Client - Org.

## Columns

14 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `a_depreciation_table_header_id` | A_Depreciation_Table_Header_ID | numeric(10,0) | yes |  | A_Depreciation_Table_Header_ID |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `a_term` | Period/Yearly | character varying(2) | yes | `PR` Period, `YR` Yearly | Period/Yearly |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `processed` | Processed | character(1) | yes | `Y` yes, `N` no | The document has been processed |
| `description` | Description | character varying(510) | yes |  | Optional short description of the record |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `a_table_rate_type` | Type | character varying(2) | yes | `AM` Amount, `RT` Rate | Type |
| `a_depreciation_table_code` | Depreciation Code | character varying(20) | yes |  | Depreciation Code |
| `a_depreciation_table_header_uu` | A_Depreciation_Table_Header_UU | character varying(36) |  |  | A_Depreciation_Table_Header_UU; default `NULL::character varying` |

key is given for 1 of 14 rows only: `a_depreciation_table_header_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `a_depreciation_table_header.a_depreciation_table_header_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |
| `a_depreciation_table_header.a_depreciation_table_header_processed_check` | `processed = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_ACCT](../../../source/data-model/a/a_asset_acct.md) | a_asset_acct.a_depreciation_table_header_id → a_depreciation_table_header.a_depreciation_table_header_id | NO ACTION |
| [A_ASSET_CHANGE](../../../source/data-model/a/a_asset_change.md) | a_asset_change.a_depreciation_table_header_id → a_depreciation_table_header.a_depreciation_table_header_id | NO ACTION |
| [A_ASSET_GROUP_ACCT](../../../source/data-model/a/a_asset_group_acct.md) | a_asset_group_acct.a_depreciation_table_header_id → a_depreciation_table_header.a_depreciation_table_header_id | NO ACTION |
| `I_ASSET` | i_asset.a_depreciation_table_header_id → a_depreciation_table_header.a_depreciation_table_header_id | NO ACTION |

```mermaid
erDiagram
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_ACCT : ""
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_CHANGE : ""
  A_DEPRECIATION_TABLE_HEADER ||--o{ A_ASSET_GROUP_ACCT : ""
  A_DEPRECIATION_TABLE_HEADER ||--o{ I_ASSET : ""
```

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_TABLE_RATE_TYPE` | `AM` | Amount |
| `A_TABLE_RATE_TYPE` | `RT` | Rate |
| `A_TERM` | `PR` | Period |
| `A_TERM` | `YR` | Yearly |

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

33 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_DEPRECIATION_TABLE_CODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_TABLE_RATE_TYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_TABLE_RATE_TYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_DEPRECIATION_TABLE_HEADER_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_TERM | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_DEPRECIATION_TABLE_CODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_4_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_TERM | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_depreciation_table_header.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
