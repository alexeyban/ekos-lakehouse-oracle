---
title: "TR-063 ADEMPIERE__AD_ISSUE"
order: 462
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.ed5082
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-063 ADEMPIERE__AD_ISSUE

|  |  |
|---|---|
| ID | TR-063 |
| Input | `bronze_idem_ADEMPIERE.AD_ISSUE` (from [ADEMPIERE.AD_ISSUE](../../source/tables/adempiere.ad_issue.md)) |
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
| BR-040 | `ADEMPIERE__AD_ISSUE`.`ISSUESOURCE`: accepted_values ['B', 'D', 'F', 'I', 'P', 'R', 'T', 'W', 'X'] (from application code). | accepted_values ['B', 'D', 'F', 'I', 'P', 'R', 'T', 'W', 'X']: not run |
| BR-041 | `ADEMPIERE__AD_ISSUE`.`SYSTEMSTATUS`: accepted_values ['E', 'I', 'P'] (from application code). | accepted_values ['E', 'I', 'P']: not run |
| CON-1762 | `silver_ADEMPIERE.AD_ISSUE` has one row per `AD_ISSUE_ID`. | unique: not run |
| CON-2749 | `ADEMPIERE__AD_ISSUE`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-2750 | `ADEMPIERE__AD_ISSUE`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-2751 | `ADEMPIERE__AD_ISSUE`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-2752 | `ADEMPIERE__AD_ISSUE`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-2753 | `ADEMPIERE__AD_ISSUE`.`R_ISSUEKNOWN_ID` references ADEMPIERE__R_ISSUEKNOWN."R_ISSUEKNOWN_ID". | relationships → ADEMPIERE__R_ISSUEKNOWN."R_ISSUEKNOWN_ID": not run |
| CON-2754 | `ADEMPIERE__AD_ISSUE`.`R_ISSUEPROJECT_ID` references ADEMPIERE__R_ISSUEPROJECT."R_ISSUEPROJECT_ID". | relationships → ADEMPIERE__R_ISSUEPROJECT."R_ISSUEPROJECT_ID": not run |
| CON-2755 | `ADEMPIERE__AD_ISSUE`.`R_ISSUESYSTEM_ID` references ADEMPIERE__R_ISSUESYSTEM."R_ISSUESYSTEM_ID". | relationships → ADEMPIERE__R_ISSUESYSTEM."R_ISSUESYSTEM_ID": not run |
| CON-2756 | `ADEMPIERE__AD_ISSUE`.`R_ISSUEUSER_ID` references ADEMPIERE__R_ISSUEUSER."R_ISSUEUSER_ID". | relationships → ADEMPIERE__R_ISSUEUSER."R_ISSUEUSER_ID": not run |
| CON-2757 | `ADEMPIERE__AD_ISSUE`.`R_REQUEST_ID` references ADEMPIERE__R_REQUEST."R_REQUEST_ID". | relationships → ADEMPIERE__R_REQUEST."R_REQUEST_ID": not run |
| CON-916 | `silver_ADEMPIERE.AD_ISSUE`: `AD_CLIENT_ID`, `AD_ISSUE_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSUESUMMARY`, `NAME`, `PROCESSED`, `RELEASENO`, `SYSTEMSTATUS`, `UPDATED`, `UPDATEDBY`, `USERNAME`, `VERSION` never NULL. | not_null (15 columns): not run 15 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ISSUE_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_ISSUE` — [model page](../../target/silver/tables/adempiere__ad_issue.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_issue-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
