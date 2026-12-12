---
title: "TR-793 ADEMPIERE__R_ISSUESOURCE"
order: 1192
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2fa5ec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-793 ADEMPIERE__R_ISSUESOURCE

How `silver_ADEMPIERE.R_ISSUESOURCE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-793 |
| Input | `bronze_idem_ADEMPIERE.R_ISSUESOURCE` (from [ADEMPIERE.R_ISSUESOURCE](../../source/data-model/r/r_issuesource.md)) |
| Output | `silver_ADEMPIERE.R_ISSUESOURCE` — [model page](../../target/silver/tables/adempiere__r_issuesource.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_ISSUESOURCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_ISSUESOURCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_ISSUESOURCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `R_ISSUESOURCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `R_ISSUESYSTEM_ID`, `R_ISSUEPROJECT_ID`, `R_ISSUEUSER_ID`, `STATISTICSINFO`, `PROFILEINFO`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2184 | `silver_ADEMPIERE.R_ISSUESOURCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `R_ISSUEPROJECT_ID`, `R_ISSUESOURCE_ID`, `R_ISSUESYSTEM_ID`, `R_ISSUEUSER_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-3027 | `silver_ADEMPIERE.R_ISSUESOURCE` has one row per `R_ISSUESOURCE_ID`. | unique: not run |
| CON-6302 | `ADEMPIERE__R_ISSUESOURCE`.`R_ISSUEPROJECT_ID` references ADEMPIERE__R_ISSUEPROJECT."R_ISSUEPROJECT_ID". | relationships → ADEMPIERE__R_ISSUEPROJECT."R_ISSUEPROJECT_ID": not run |
| CON-6303 | `ADEMPIERE__R_ISSUESOURCE`.`R_ISSUESYSTEM_ID` references ADEMPIERE__R_ISSUESYSTEM."R_ISSUESYSTEM_ID". | relationships → ADEMPIERE__R_ISSUESYSTEM."R_ISSUESYSTEM_ID": not run |
| CON-6304 | `ADEMPIERE__R_ISSUESOURCE`.`R_ISSUEUSER_ID` references ADEMPIERE__R_ISSUEUSER."R_ISSUEUSER_ID". | relationships → ADEMPIERE__R_ISSUEUSER."R_ISSUEUSER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_ISSUESOURCE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_ISSUESOURCE` — [model page](../../target/silver/tables/adempiere__r_issuesource.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_issuesource-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
