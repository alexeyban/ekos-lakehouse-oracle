---
title: "TR-063 ADEMPIERE__AD_ISSUE"
order: 462
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a4d8f7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-063 ADEMPIERE__AD_ISSUE

How `silver_ADEMPIERE.AD_ISSUE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-063 |
| Input | `bronze_idem_ADEMPIERE.AD_ISSUE` (from [ADEMPIERE.AD_ISSUE](../../source/data-model/ad/ad_issue.md)) |
| Output | `silver_ADEMPIERE.AD_ISSUE` — [model page](../../target/silver/tables/adempiere__ad_issue.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ISSUE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ISSUE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ISSUE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISVANILLASYSTEM` = computed as `CASE "ISVANILLASYSTEM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISREPRODUCIBLE` = computed as `CASE "ISREPRODUCIBLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `AD_ISSUE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `RELEASENO`, `VERSION`, `NAME`, `USERNAME`, `SUPPORTEMAIL` and 33 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-040 | `ADEMPIERE__AD_ISSUE`.`ISSUESOURCE`: accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form (from application code). | accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form: not run |
| CON-041 | `ADEMPIERE__AD_ISSUE`.`SYSTEMSTATUS`: accepted values `E` Evaluation, `I` Implementation, `P` Production (from application code). | accepted values `E` Evaluation, `I` Implementation, `P` Production: not run |
| CON-1457 | `silver_ADEMPIERE.AD_ISSUE`: `AD_CLIENT_ID`, `AD_ISSUE_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSUESUMMARY`, `NAME`, `PROCESSED`, `RELEASENO`, `SYSTEMSTATUS`, `UPDATED`, `UPDATEDBY`, `USERNAME`, `VERSION` never NULL. | not_null (15 columns): not run 15 |
| CON-2303 | `silver_ADEMPIERE.AD_ISSUE` has one row per `AD_ISSUE_ID`. | unique: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__AD_ISSUE`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID" on `AD_FORM_ID`, `AD_PROCESS_ID`, `AD_WINDOW_ID`, `A_ASSET_ID`, `R_ISSUEKNOWN_ID`, `R_ISSUEPROJECT_ID`, `R_ISSUESYSTEM_ID`, `R_ISSUEUSER_ID`, `R_REQUEST_ID` (CON-3290 to CON-3298; tests: not run 9).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ISSUE_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_ISSUE` — [model page](../../target/silver/tables/adempiere__ad_issue.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_issue-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
