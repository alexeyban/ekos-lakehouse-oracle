---
title: "TR-444 ADEMPIERE__C_JOBASSIGNMENT"
order: 843
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f5657d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-444 ADEMPIERE__C_JOBASSIGNMENT

|  |  |
|---|---|
| ID | TR-444 |
| Input | `bronze_idem_ADEMPIERE.C_JOBASSIGNMENT` (from [ADEMPIERE.C_JOBASSIGNMENT](../../source/tables/adempiere.c_jobassignment.md)) |
| Output | `silver_ADEMPIERE.C_JOBASSIGNMENT` — [model page](../../target/silver/tables/adempiere__c_jobassignment.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_JOBASSIGNMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_JOBASSIGNMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_JOBASSIGNMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_JOBASSIGNMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USER_ID`, `C_JOB_ID`, `VALIDFROM`, `VALIDTO`, `DESCRIPTION` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1296 | `silver_ADEMPIERE.C_JOBASSIGNMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `C_JOBASSIGNMENT_ID`, `C_JOB_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY`, `VALIDFROM` never NULL. | not_null (11 columns): not run 11 |
| CON-2140 | `silver_ADEMPIERE.C_JOBASSIGNMENT` has one row per `C_JOBASSIGNMENT_ID`. | unique: not run |
| CON-4208 | `ADEMPIERE__C_JOBASSIGNMENT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4209 | `ADEMPIERE__C_JOBASSIGNMENT`.`C_JOB_ID` references ADEMPIERE__C_JOB."C_JOB_ID". | relationships → ADEMPIERE__C_JOB."C_JOB_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_JOBASSIGNMENT_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_JOBASSIGNMENT` — [model page](../../target/silver/tables/adempiere__c_jobassignment.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_jobassignment-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
