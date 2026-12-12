---
title: "TR-740 ADEMPIERE__PA_GOAL"
order: 1139
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cc864e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-740 ADEMPIERE__PA_GOAL

How `silver_ADEMPIERE.PA_GOAL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-740 |
| Input | `bronze_idem_ADEMPIERE.PA_GOAL` (from [ADEMPIERE.PA_GOAL](../../source/data-model/pa/pa_goal.md)) |
| Output | `silver_ADEMPIERE.PA_GOAL` — [model page](../../target/silver/tables/adempiere__pa_goal.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_GOAL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_GOAL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_GOAL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSUMMARY` = computed as `CASE "ISSUMMARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `PA_GOAL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `SEQNO`, `NAME`, `DESCRIPTION`, `NOTE`, `AD_USER_ID` and 15 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2131 | `silver_ADEMPIERE.PA_GOAL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CHARTTYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSUMMARY`, `MEASURESCOPE`, `MEASURETARGET`, `NAME`, `PA_COLORSCHEMA_ID`, `PA_GOAL_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2974 | `silver_ADEMPIERE.PA_GOAL` has one row per `PA_GOAL_ID`. | unique: not run |
| CON-449 | `ADEMPIERE__PA_GOAL`.`CHARTTYPE`: accepted values `AC` Area Chart, `BC` Bar Chart, `LC` Line Chart, `PC` Pie Chart, `RC` Ring Chart, `WC` Waterfall Chart (from application code). | accepted values `AC` Area Chart, `BC` Bar Chart, `LC` Line Chart, `PC` Pie Chart, `RC` Ring Chart, `WC` Waterfall Chart: not run |
| CON-450 | `ADEMPIERE__PA_GOAL`.`MEASUREDISPLAY`: accepted values `0` Total, `1` Year, `3` Quarter, `5` Month, `7` Week, `8` Day (from application code). | accepted values `0` Total, `1` Year, `3` Quarter, `5` Month, `7` Week, `8` Day: not run |
| CON-451 | `ADEMPIERE__PA_GOAL`.`MEASURESCOPE`: accepted values `0` Total, `1` Year, `3` Quarter, `5` Month, `7` Week, `8` Day (from application code). | accepted values `0` Total, `1` Year, `3` Quarter, `5` Month, `7` Week, `8` Day: not run |
| CON-6053 | `ADEMPIERE__PA_GOAL`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-6054 | `ADEMPIERE__PA_GOAL`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-6055 | `ADEMPIERE__PA_GOAL`.`PA_COLORSCHEMA_ID` references ADEMPIERE__PA_COLORSCHEMA."PA_COLORSCHEMA_ID". | relationships → ADEMPIERE__PA_COLORSCHEMA."PA_COLORSCHEMA_ID": not run |
| CON-6056 | `ADEMPIERE__PA_GOAL`.`PA_GOALPARENT_ID` references ADEMPIERE__PA_GOAL."PA_GOAL_ID". | relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID": not run |
| CON-6057 | `ADEMPIERE__PA_GOAL`.`PA_MEASURE_ID` references ADEMPIERE__PA_MEASURE."PA_MEASURE_ID". | relationships → ADEMPIERE__PA_MEASURE."PA_MEASURE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_GOAL_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_GOAL` — [model page](../../target/silver/tables/adempiere__pa_goal.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_goal-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
