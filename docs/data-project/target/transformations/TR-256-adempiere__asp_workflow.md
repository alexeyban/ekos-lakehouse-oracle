---
title: "TR-256 ADEMPIERE__ASP_WORKFLOW"
order: 655
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.531297
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-256 ADEMPIERE__ASP_WORKFLOW

How `silver_ADEMPIERE.ASP_WORKFLOW` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-256 |
| Input | `bronze_idem_ADEMPIERE.ASP_WORKFLOW` (from [ADEMPIERE.ASP_WORKFLOW](../../source/data-model/asp/asp_workflow.md)) |
| Output | `silver_ADEMPIERE.ASP_WORKFLOW` — [model page](../../target/silver/tables/adempiere__asp_workflow.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.ASP_WORKFLOW`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `ASP_WORKFLOW_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `ASP_WORKFLOW_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `ASP_LEVEL_ID`, `ASP_STATUS`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ASP_WORKFLOW_ID`, `ASP_WORKFLOW_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-164 | `ADEMPIERE__ASP_WORKFLOW`.`ASP_STATUS`: accepted values `H` Hide, `S` Show, `U` Undefined (from application code). | accepted values `H` Hide, `S` Show, `U` Undefined: not run |
| CON-1650 | `silver_ADEMPIERE.ASP_WORKFLOW`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WORKFLOW_ID`, `ASP_LEVEL_ID`, `ASP_STATUS`, `ASP_WORKFLOW_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2495 | `silver_ADEMPIERE.ASP_WORKFLOW` has one row per `ASP_WORKFLOW_ID`. | unique: not run |
| CON-3962 | `ADEMPIERE__ASP_WORKFLOW`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-3963 | `ADEMPIERE__ASP_WORKFLOW`.`ASP_LEVEL_ID` references ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID". | relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each ASP_WORKFLOW_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.ASP_WORKFLOW` — [model page](../../target/silver/tables/adempiere__asp_workflow.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__asp_workflow-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
