---
title: "TR-791 ADEMPIERE__R_ISSUEPROJECT"
order: 1190
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.b5949f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-791 ADEMPIERE__R_ISSUEPROJECT

|  |  |
|---|---|
| ID | TR-791 |
| Input | `bronze_idem_ADEMPIERE.R_ISSUEPROJECT` (from [ADEMPIERE.R_ISSUEPROJECT](../../source/tables/adempiere.r_issueproject.md)) |
| Output | `silver_ADEMPIERE.R_ISSUEPROJECT` — [model page](../../target/silver/tables/adempiere__r_issueproject.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_ISSUEPROJECT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_ISSUEPROJECT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_ISSUEPROJECT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `R_ISSUEPROJECT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `A_ASSET_ID`, `C_PROJECT_ID`, `STATISTICSINFO` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-510 | `ADEMPIERE__R_ISSUEPROJECT`.`SYSTEMSTATUS`: accepted_values ['E', 'I', 'P'] (from application code). | accepted_values ['E', 'I', 'P']: not run |
| CON-1641 | `silver_ADEMPIERE.R_ISSUEPROJECT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `R_ISSUEPROJECT_ID`, `SYSTEMSTATUS`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2484 | `silver_ADEMPIERE.R_ISSUEPROJECT` has one row per `R_ISSUEPROJECT_ID`. | unique: not run |
| CON-5759 | `ADEMPIERE__R_ISSUEPROJECT`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-5760 | `ADEMPIERE__R_ISSUEPROJECT`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_ISSUEPROJECT_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.R_ISSUEPROJECT` — [model page](../../target/silver/tables/adempiere__r_issueproject.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_issueproject-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
