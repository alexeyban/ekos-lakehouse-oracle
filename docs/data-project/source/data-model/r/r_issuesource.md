---
title: "R_ISSUESOURCE"
order: 10
ekos_generated: true
ekos_estate_version: 5
doc_id: DM-SRC-PHY
purpose: "Tables, engine types, keys and constraints of the source as the database states them."
owner: "Data Architect"
status: generated
version: 2.61e2fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# R_ISSUESOURCE

Area [R](../../../source/data-model/r/index.md) · class **business** (proposed) · read from database `idempiere-db` (owner `adempiere`)

## Columns

13 column(s). *Values* lists a coded column's values with their labels; *→* is the table a column points to — declared by the database, or *(code)* when only the application's code says so. Counts come from the profile; no value is ever read from a row.

| column | type | key | required | notes |
|---|---|---|---|---|
| `r_issuesource_id` | numeric(10,0) | PK | yes |  |
| `ad_client_id` | numeric(10,0) |  | yes |  |
| `ad_org_id` | numeric(10,0) |  | yes |  |
| `isactive` | character(1) |  | yes | default `'Y'::bpchar` |
| `created` | timestamp without time zone |  | yes | default `now()` |
| `createdby` | numeric(10,0) |  | yes |  |
| `updated` | timestamp without time zone |  | yes | default `now()` |
| `updatedby` | numeric(10,0) |  | yes |  |
| `r_issuesystem_id` | numeric(10,0) | → [R_ISSUESYSTEM](../../../source/data-model/r/r_issuesystem.md) | yes |  |
| `r_issueproject_id` | numeric(10,0) | → [R_ISSUEPROJECT](../../../source/data-model/r/r_issueproject.md) | yes |  |
| `r_issueuser_id` | numeric(10,0) | → [R_ISSUEUSER](../../../source/data-model/r/r_issueuser.md) | yes |  |
| `statisticsinfo` | character varying(60) |  |  |  |
| `profileinfo` | character varying(60) |  |  |  |

## Check constraints

| name | expression |
|---|---|
| `r_issuesource.r_issuesource_isactive_check` | `isactive = ANY (ARRAY['Y'::bpchar, 'N'::bpchar])` |

## Keys and references

**Declared — references**

| table | columns | on delete |
|---|---|---|
| [R_ISSUEPROJECT](../../../source/data-model/r/r_issueproject.md) | r_issuesource.r_issueproject_id → r_issueproject.r_issueproject_id | NO ACTION |
| [R_ISSUESYSTEM](../../../source/data-model/r/r_issuesystem.md) | r_issuesource.r_issuesystem_id → r_issuesystem.r_issuesystem_id | NO ACTION |
| [R_ISSUEUSER](../../../source/data-model/r/r_issueuser.md) | r_issuesource.r_issueuser_id → r_issueuser.r_issueuser_id | NO ACTION |

**Declared — referenced by**

_None._

```mermaid
erDiagram
  R_ISSUEPROJECT ||--o{ R_ISSUESOURCE : ""
  R_ISSUESYSTEM ||--o{ R_ISSUESOURCE : ""
  R_ISSUEUSER ||--o{ R_ISSUESOURCE : ""
```

## How it changes

- updates: **po_only**
- deletes: **never_deleted_in_code**
- change log: **unknown**
- evidence: 0 citation(s)
- status: **hypothesis**

## Schema history

12 change(s); the latest:

| applied | release | operation | column | tickets |
|---|---|---|---|---|
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `drop_constraint` |  | IDEMPIERE-5075 |
| 2021-12-05T16:45 | i8.2z | `add_constraint` |  | IDEMPIERE-5075 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | PROFILEINFO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `modify_column` | STATISTICSINFO | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_2_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `drop_column` | tmp_col_1_tmp | IDEMPIERE-3862 |
| 2020-08-04T01:00 | i7.1z | `add_column` | tmp_col_1_tmp | IDEMPIERE-3862 |

## Open conflicts

| type | attribute | explanation |
|---|---|---|
| `table_without_model` | `model_class` | unexplained |

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="table.r_issuesource.notes" -->
<!-- Business notes about this table. -->
<!-- /ekos:manual -->
