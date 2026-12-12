---
title: "A_ASSET_REVAL_INDEX"
order: 21
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.c36f74
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_REVAL_INDEX

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

Application model: `org.compiere.model.X_A_Asset_Reval_Index`, access level 7 - System - Client - Org.

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | business name | type | required | values | notes |
|---|---|---|---|---|---|
| `a_asset_reval_index_id` | Asset Reval Index | numeric(10,0) | yes |  | Asset Reval Index |
| `ad_client_id` | Tenant | numeric(10,0) | yes |  | Tenant for this installation. |
| `a_effective_date` | Effective Date | timestamp without time zone | yes |  | Effective Date |
| `a_reval_multiplier` | Reval. Multiplier | character varying(3) | yes | `FAC` Factor, `IND` Index | Reval. Multiplier |
| `created` | Created | timestamp without time zone | yes |  | Date this record was created; default `statement_timestamp()` |
| `isactive` | Active | character(1) | yes | `Y` yes, `N` no | The record is active in the system |
| `updatedby` | Updated By | numeric(10,0) | yes |  | User who updated this records |
| `updated` | Updated | timestamp without time zone | yes |  | Date this record was updated; default `statement_timestamp()` |
| `createdby` | Created By | numeric(10,0) | yes |  | User who created this records |
| `a_reval_rate` | Reval. Rate | numeric | yes |  | Reval. Rate |
| `a_reval_code` | Reval. Code | character varying(3) | yes | `R01` Revaluation Code #1, `R02` Revaluation Code #2, `R03` Revaluation Code #3 | Reval. Code |
| `ad_org_id` | Organization | numeric(10,0) | yes |  | Organizational entity within tenant |
| `a_asset_reval_index_uu` | A_Asset_Reval_Index_UU | character varying(36) |  |  | A_Asset_Reval_Index_UU; default `NULL::character varying` |

key is given for 1 of 13 rows only: `a_asset_reval_index_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `a_asset_reval_index.a_asset_reval_index_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

_None._

## Codes

The values the application's code names for 2 coded column(s), each with its label. The labels come from the application model; no value is read from a row.

| column | value | meaning |
|---|---|---|
| `A_REVAL_CODE` | `R01` | Revaluation Code #1 |
| `A_REVAL_CODE` | `R02` | Revaluation Code #2 |
| `A_REVAL_CODE` | `R03` | Revaluation Code #3 |
| `A_REVAL_MULTIPLIER` | `FAC` | Factor |
| `A_REVAL_MULTIPLIER` | `IND` | Index |

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

23 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_REVAL_CODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_REVAL_CODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_REVAL_MULTIPLIER | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_REVAL_INDEX_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_REVAL_MULTIPLIER | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_REVAL_MULTIPLIER | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_REVAL_CODE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_reval_index.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
