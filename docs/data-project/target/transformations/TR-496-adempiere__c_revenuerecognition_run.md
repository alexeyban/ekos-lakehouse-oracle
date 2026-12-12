---
title: "TR-496 ADEMPIERE__C_REVENUERECOGNITION_RUN"
order: 895
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d14437
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-496 ADEMPIERE__C_REVENUERECOGNITION_RUN

How `silver_ADEMPIERE.C_REVENUERECOGNITION_RUN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-496 |
| Input | `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION_RUN` (from [ADEMPIERE.C_REVENUERECOGNITION_RUN](../../source/data-model/c/c_revenuerecognition_run.md)) |
| Output | `silver_ADEMPIERE.C_REVENUERECOGNITION_RUN` — [model page](../../target/silver/tables/adempiere__c_revenuerecognition_run.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION_RUN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_REVENUERECOGNITION_RUN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_REVENUERECOGNITION_RUN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_REVENUERECOGNITION_RUN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_REVENUERECOGNITION_PLAN_ID`, `GL_JOURNAL_ID`, `RECOGNIZEDAMT`, `C_REVENUERECOGNITION_RUN_UU`, `DATERECOGNIZED` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1889 | `silver_ADEMPIERE.C_REVENUERECOGNITION_RUN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_REVENUERECOGNITION_PLAN_ID`, `C_REVENUERECOGNITION_RUN_ID`, `ISACTIVE`, `RECOGNIZEDAMT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2733 | `silver_ADEMPIERE.C_REVENUERECOGNITION_RUN` has one row per `C_REVENUERECOGNITION_RUN_ID`. | unique: not run |
| CON-5024 | `ADEMPIERE__C_REVENUERECOGNITION_RUN`.`C_REVENUERECOGNITION_PLAN_ID` references ADEMPIERE__C_REVENUERECOGNITION_PLAN."C_REVENUERECOGNITION_PLAN_ID". | relationships → ADEMPIERE__C_REVENUERECOGNITION_PLAN."C_REVENUERECOGNITION_PLAN_ID": not run |
| CON-5025 | `ADEMPIERE__C_REVENUERECOGNITION_RUN`.`C_REVENUERECOG_SERVICE_ID` references ADEMPIERE__C_REVENUERECOG_SERVICE."C_REVENUERECOG_SERVICE_ID". | relationships → ADEMPIERE__C_REVENUERECOG_SERVICE."C_REVENUERECOG_SERVICE_ID": not run |
| CON-5026 | `ADEMPIERE__C_REVENUERECOGNITION_RUN`.`GL_JOURNAL_ID` references ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID". | relationships → ADEMPIERE__GL_JOURNAL."GL_JOURNAL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_REVENUERECOGNITION_RUN_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_REVENUERECOGNITION_RUN` — [model page](../../target/silver/tables/adempiere__c_revenuerecognition_run.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_revenuerecognition_run-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
