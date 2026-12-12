---
title: "TR-785 ADEMPIERE__R_CATEGORYUPDATES"
order: 1184
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.eabc1e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-785 ADEMPIERE__R_CATEGORYUPDATES

How `silver_ADEMPIERE.R_CATEGORYUPDATES` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-785 |
| Input | `bronze_idem_ADEMPIERE.R_CATEGORYUPDATES` (from [ADEMPIERE.R_CATEGORYUPDATES](../../source/data-model/r/r_categoryupdates.md)) |
| Output | `silver_ADEMPIERE.R_CATEGORYUPDATES` — [model page](../../target/silver/tables/adempiere__r_categoryupdates.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_CATEGORYUPDATES`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USER_ID`, `R_CATEGORY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USER_ID`, `R_CATEGORY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_USER_ID`, `R_CATEGORY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `R_CATEGORYUPDATES_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2176 | `silver_ADEMPIERE.R_CATEGORYUPDATES`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSELFSERVICE`, `R_CATEGORY_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-3019 | `silver_ADEMPIERE.R_CATEGORYUPDATES` has one row per `AD_USER_ID`, `R_CATEGORY_ID`. | unique combination (AD_USER_ID, R_CATEGORY_ID): not run |
| CON-6288 | `ADEMPIERE__R_CATEGORYUPDATES`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-6289 | `ADEMPIERE__R_CATEGORYUPDATES`.`R_CATEGORY_ID` references ADEMPIERE__R_CATEGORY."R_CATEGORY_ID". | relationships → ADEMPIERE__R_CATEGORY."R_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USER_ID, R_CATEGORY_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_CATEGORYUPDATES` — [model page](../../target/silver/tables/adempiere__r_categoryupdates.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_categoryupdates-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
