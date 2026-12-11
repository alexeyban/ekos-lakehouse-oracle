---
title: "TR-443 ADEMPIERE__C_JOB"
order: 842
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f87392
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-443 ADEMPIERE__C_JOB

|  |  |
|---|---|
| ID | TR-443 |
| Input | `bronze_idem_ADEMPIERE.C_JOB` (from [ADEMPIERE.C_JOB](../../source/tables/adempiere.c_job.md)) |
| Output | `silver_ADEMPIERE.C_JOB` — [model page](../../target/silver/tables/adempiere__c_job.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_JOB`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_JOB_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_JOB_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISEMPLOYEE` = computed as `CASE "ISEMPLOYEE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_JOB_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `C_JOBCATEGORY_ID`, `C_JOB_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1295 | `silver_ADEMPIERE.C_JOB`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_JOBCATEGORY_ID`, `C_JOB_ID`, `ISACTIVE`, `ISEMPLOYEE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2139 | `silver_ADEMPIERE.C_JOB` has one row per `C_JOB_ID`. | unique: not run |
| CON-4207 | `ADEMPIERE__C_JOB`.`C_JOBCATEGORY_ID` references ADEMPIERE__C_JOBCATEGORY."C_JOBCATEGORY_ID". | relationships → ADEMPIERE__C_JOBCATEGORY."C_JOBCATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_JOB_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_JOB` — [model page](../../target/silver/tables/adempiere__c_job.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_job-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
