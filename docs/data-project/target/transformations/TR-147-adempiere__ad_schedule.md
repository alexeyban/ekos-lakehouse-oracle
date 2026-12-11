---
title: "TR-147 ADEMPIERE__AD_SCHEDULE"
order: 546
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.da2b93
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-147 ADEMPIERE__AD_SCHEDULE

|  |  |
|---|---|
| ID | TR-147 |
| Input | `bronze_idem_ADEMPIERE.AD_SCHEDULE` (from [ADEMPIERE.AD_SCHEDULE](../../source/tables/adempiere.ad_schedule.md)) |
| Output | `silver_ADEMPIERE.AD_SCHEDULE` — [model page](../../target/silver/tables/adempiere__ad_schedule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_SCHEDULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_SCHEDULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_SCHEDULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISIGNOREPROCESSINGTIME` = computed as `CASE "ISIGNOREPROCESSINGTIME" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSYSTEMSCHEDULE` = computed as `CASE "ISSYSTEMSCHEDULE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SCHEDULE_ID`, `CREATED`, `CREATEDBY`, `CRONPATTERN`, `DESCRIPTION`, `FREQUENCY`, `FREQUENCYTYPE`, `MONTHDAY`, `RUNONLYONIP`, `SCHEDULETYPE` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-083 | `ADEMPIERE__AD_SCHEDULE`.`FREQUENCYTYPE`: accepted_values ['D', 'H', 'M'] (from application code). | accepted_values ['D', 'H', 'M']: not run |
| BR-084 | `ADEMPIERE__AD_SCHEDULE`.`SCHEDULETYPE`: accepted_values ['C', 'F', 'M', 'W'] (from application code). | accepted_values ['C', 'F', 'M', 'W']: not run |
| BR-085 | `ADEMPIERE__AD_SCHEDULE`.`WEEKDAY`: accepted_values ['1', '2', '3', '4', '5', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '5', '6', '7']: not run |
| CON-1000 | `silver_ADEMPIERE.AD_SCHEDULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SCHEDULE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISIGNOREPROCESSINGTIME`, `ISSYSTEMSCHEDULE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1846 | `silver_ADEMPIERE.AD_SCHEDULE` has one row per `AD_SCHEDULE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_SCHEDULE_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_SCHEDULE` — [model page](../../target/silver/tables/adempiere__ad_schedule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_schedule-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
