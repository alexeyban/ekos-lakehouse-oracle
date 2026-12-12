---
title: "TR-175 ADEMPIERE__AD_TASKINSTANCE"
order: 574
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a02680
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-175 ADEMPIERE__AD_TASKINSTANCE

How `silver_ADEMPIERE.AD_TASKINSTANCE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-175 |
| Input | `bronze_idem_ADEMPIERE.AD_TASKINSTANCE` (from [ADEMPIERE.AD_TASKINSTANCE](../../source/data-model/ad/ad_taskinstance.md)) |
| Output | `silver_ADEMPIERE.AD_TASKINSTANCE` — [model page](../../target/silver/tables/adempiere__ad_taskinstance.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TASKINSTANCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TASKINSTANCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TASKINSTANCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_TASKINSTANCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_TASK_ID`, `AD_TASKINSTANCE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1569 | `silver_ADEMPIERE.AD_TASKINSTANCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TASKINSTANCE_ID`, `AD_TASK_ID`, `CREATED`, `ISACTIVE`, `UPDATED` never NULL. | not_null (7 columns): not run 7 |
| CON-2414 | `silver_ADEMPIERE.AD_TASKINSTANCE` has one row per `AD_TASKINSTANCE_ID`. | unique: not run |
| CON-3685 | `ADEMPIERE__AD_TASKINSTANCE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3686 | `ADEMPIERE__AD_TASKINSTANCE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3687 | `ADEMPIERE__AD_TASKINSTANCE`.`AD_TASK_ID` references ADEMPIERE__AD_TASK."AD_TASK_ID". | relationships → ADEMPIERE__AD_TASK."AD_TASK_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TASKINSTANCE_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_TASKINSTANCE` — [model page](../../target/silver/tables/adempiere__ad_taskinstance.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_taskinstance-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
