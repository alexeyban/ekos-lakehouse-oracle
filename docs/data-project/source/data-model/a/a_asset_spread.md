---
title: "A_ASSET_SPREAD"
order: 23
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.ea417f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# A_ASSET_SPREAD

Area [A](../../../source/data-model/a/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

25 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | required | notes |
|---|---|---|---|
| `a_asset_spread_id` | numeric(10,0) | yes |  |
| `description` | character varying(255) |  |  |
| `ad_client_id` | numeric(10,0) | yes |  |
| `a_asset_spread_type` | character varying(20) |  |  |
| `a_period_10` | numeric | yes |  |
| `a_period_12` | numeric | yes |  |
| `a_period_14` | numeric | yes |  |
| `a_period_3` | numeric | yes |  |
| `a_period_5` | numeric | yes |  |
| `a_period_7` | numeric | yes |  |
| `updatedby` | numeric(10,0) | yes |  |
| `updated` | timestamp without time zone | yes | default `statement_timestamp()` |
| `isactive` | character(1) | yes |  |
| `createdby` | numeric(10,0) | yes |  |
| `created` | timestamp without time zone | yes | default `statement_timestamp()` |
| `a_period_9` | numeric | yes |  |
| `a_period_8` | numeric | yes |  |
| `a_period_6` | numeric | yes |  |
| `a_period_4` | numeric | yes |  |
| `a_period_2` | numeric | yes |  |
| `a_period_13` | numeric | yes |  |
| `a_period_11` | numeric | yes |  |
| `a_period_1` | numeric | yes |  |
| `ad_org_id` | numeric(10,0) | yes |  |
| `a_asset_spread_uu` | character varying(36) |  | default `NULL::character varying` |

key is given for 1 of 25 rows only: `a_asset_spread_id` (PK).

## Check constraints

| name | expression |
|---|---|
| `a_asset_spread.a_asset_spread_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

_None._

**Declared — referenced by**

| table | columns | on delete |
|---|---|---|
| [A_ASSET_ACCT](../../../source/data-model/a/a_asset_acct.md) | a_asset_acct.a_asset_spread_id → a_asset_spread.a_asset_spread_id | NO ACTION |

```mermaid
erDiagram
  A_ASSET_SPREAD ||--o{ A_ASSET_ACCT : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

19 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2023-04-09T15:47 | iD11 | `add_constraint` |  | IDEMPIERE-5567 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_SPREAD_TYPE | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | DESCRIPTION | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | A_ASSET_SPREAD_UU | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_3_tmp | IDEMPIERE-3862 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | created | IDEMPIERE-709 |
| 2014-05-02T10:09 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | updated | IDEMPIERE-709 |
| 2014-04-17T15:00 | i2.0 | `modify_column` | created | IDEMPIERE-709 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.a_asset_spread.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
