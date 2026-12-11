---
title: "TR-806 ADEMPIERE__R_REQUESTUPDATES"
order: 1205
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.186043
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-806 ADEMPIERE__R_REQUESTUPDATES

|  |  |
|---|---|
| ID | TR-806 |
| Input | `bronze_idem_ADEMPIERE.R_REQUESTUPDATES` (from [ADEMPIERE.R_REQUESTUPDATES](../../source/tables/adempiere.r_requestupdates.md)) |
| Output | `silver_ADEMPIERE.R_REQUESTUPDATES` — [model page](../../target/silver/tables/adempiere__r_requestupdates.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_REQUESTUPDATES`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USER_ID`, `R_REQUEST_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USER_ID`, `R_REQUEST_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_USER_ID`, `R_REQUEST_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `R_REQUESTUPDATES_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1656 | `silver_ADEMPIERE.R_REQUESTUPDATES`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSELFSERVICE`, `R_REQUEST_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2499 | `silver_ADEMPIERE.R_REQUESTUPDATES` has one row per `AD_USER_ID`, `R_REQUEST_ID`. | unique combination (AD_USER_ID, R_REQUEST_ID): not run |
| CON-5826 | `ADEMPIERE__R_REQUESTUPDATES`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5827 | `ADEMPIERE__R_REQUESTUPDATES`.`R_REQUEST_ID` references ADEMPIERE__R_REQUEST."R_REQUEST_ID". | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USER_ID, R_REQUEST_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_REQUESTUPDATES` — [model page](../../target/silver/tables/adempiere__r_requestupdates.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__r_requestupdates-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
