---
title: "TR-240 ADEMPIERE__AD_WORKFLOWPROCESSOR"
order: 639
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7f0b7e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-240 ADEMPIERE__AD_WORKFLOWPROCESSOR

How `silver_ADEMPIERE.AD_WORKFLOWPROCESSOR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-240 |
| Input | `bronze_idem_ADEMPIERE.AD_WORKFLOWPROCESSOR` (from [ADEMPIERE.AD_WORKFLOWPROCESSOR](../../source/data-model/ad/ad_workflowprocessor.md)) |
| Output | `silver_ADEMPIERE.AD_WORKFLOWPROCESSOR` — [model page](../../target/silver/tables/adempiere__ad_workflowprocessor.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_WORKFLOWPROCESSOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_WORKFLOWPROCESSOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_WORKFLOWPROCESSOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_WORKFLOWPROCESSOR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `FREQUENCYTYPE`, `FREQUENCY`, `DATELASTRUN` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1634 | `silver_ADEMPIERE.AD_WORKFLOWPROCESSOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SCHEDULE_ID`, `AD_WORKFLOWPROCESSOR_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `KEEPLOGDAYS`, `NAME`, `SUPERVISOR_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2479 | `silver_ADEMPIERE.AD_WORKFLOWPROCESSOR` has one row per `AD_WORKFLOWPROCESSOR_ID`. | unique: not run |
| CON-3922 | `ADEMPIERE__AD_WORKFLOWPROCESSOR`.`AD_SCHEDULE_ID` references ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID". | relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID": not run |
| CON-3923 | `ADEMPIERE__AD_WORKFLOWPROCESSOR`.`SUPERVISOR_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_WORKFLOWPROCESSOR_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_WORKFLOWPROCESSOR` — [model page](../../target/silver/tables/adempiere__ad_workflowprocessor.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_workflowprocessor-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
