---
title: "TR-740 ADEMPIERE__PA_GOAL"
order: 1139
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f0a4ff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-740 ADEMPIERE__PA_GOAL

|  |  |
|---|---|
| ID | TR-740 |
| Input | `bronze_idem_ADEMPIERE.PA_GOAL` (from [ADEMPIERE.PA_GOAL](../../source/tables/adempiere.pa_goal.md)) |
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
| BR-449 | `ADEMPIERE__PA_GOAL`.`CHARTTYPE`: accepted_values ['AC', 'BC', 'LC', 'PC', 'RC', 'WC'] (from application code). | accepted_values ['AC', 'BC', 'LC', 'PC', 'RC', 'WC']: not run |
| BR-450 | `ADEMPIERE__PA_GOAL`.`MEASUREDISPLAY`: accepted_values ['0', '1', '3', '5', '7', '8'] (from application code). | accepted_values ['0', '1', '3', '5', '7', '8']: not run |
| BR-451 | `ADEMPIERE__PA_GOAL`.`MEASURESCOPE`: accepted_values ['0', '1', '3', '5', '7', '8'] (from application code). | accepted_values ['0', '1', '3', '5', '7', '8']: not run |
| CON-1590 | `silver_ADEMPIERE.PA_GOAL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CHARTTYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSUMMARY`, `MEASURESCOPE`, `MEASURETARGET`, `NAME`, `PA_COLORSCHEMA_ID`, `PA_GOAL_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2433 | `silver_ADEMPIERE.PA_GOAL` has one row per `PA_GOAL_ID`. | unique: not run |
| CON-5512 | `ADEMPIERE__PA_GOAL`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-5513 | `ADEMPIERE__PA_GOAL`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5514 | `ADEMPIERE__PA_GOAL`.`PA_COLORSCHEMA_ID` references ADEMPIERE__PA_COLORSCHEMA."PA_COLORSCHEMA_ID". | relationships → ADEMPIERE__PA_COLORSCHEMA."PA_COLORSCHEMA_ID": not run |
| CON-5515 | `ADEMPIERE__PA_GOAL`.`PA_GOALPARENT_ID` references ADEMPIERE__PA_GOAL."PA_GOAL_ID". | relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID": not run |
| CON-5516 | `ADEMPIERE__PA_GOAL`.`PA_MEASURE_ID` references ADEMPIERE__PA_MEASURE."PA_MEASURE_ID". | relationships → ADEMPIERE__PA_MEASURE."PA_MEASURE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_GOAL_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_GOAL` — [model page](../../target/silver/tables/adempiere__pa_goal.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_goal-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
