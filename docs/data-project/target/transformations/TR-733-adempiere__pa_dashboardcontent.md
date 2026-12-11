---
title: "TR-733 ADEMPIERE__PA_DASHBOARDCONTENT"
order: 1132
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c7479f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-733 ADEMPIERE__PA_DASHBOARDCONTENT

|  |  |
|---|---|
| ID | TR-733 |
| Input | `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT` (from [ADEMPIERE.PA_DASHBOARDCONTENT](../../source/tables/adempiere.pa_dashboardcontent.md)) |
| Output | `silver_ADEMPIERE.PA_DASHBOARDCONTENT` — [model page](../../target/silver/tables/adempiere__pa_dashboardcontent.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_DASHBOARDCONTENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_DASHBOARDCONTENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCOLLAPSIBLE` = computed as `CASE "ISCOLLAPSIBLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSHOWINDASHBOARD` = computed as `CASE "ISSHOWINDASHBOARD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISEMBEDREPORTCONTENT` = computed as `CASE "ISEMBEDREPORTCONTENT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISCOLLAPSEDBYDEFAULT` = computed as `CASE "ISCOLLAPSEDBYDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISSHOWINLOGIN` = computed as `CASE "ISSHOWINLOGIN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISSHOWTITLE` = computed as `CASE "ISSHOWTITLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISMAXIMIZABLE` = computed as `CASE "ISMAXIMIZABLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
18. (result) Pass through `PA_DASHBOARDCONTENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `AD_WINDOW_ID`, `DESCRIPTION`, `HTML`, `LINE` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-448 | `ADEMPIERE__PA_DASHBOARDCONTENT`.`GOALDISPLAY`: accepted_values ['C', 'G', 'T'] (from application code). | accepted_values ['C', 'G', 'T']: not run |
| CON-1583 | `silver_ADEMPIERE.PA_DASHBOARDCONTENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCOLLAPSEDBYDEFAULT`, `ISCOLLAPSIBLE`, `ISEMBEDREPORTCONTENT`, `ISMAXIMIZABLE`, `ISSHOWINDASHBOARD`, `ISSHOWTITLE`, `NAME`, `PA_DASHBOARDCONTENT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2426 | `silver_ADEMPIERE.PA_DASHBOARDCONTENT` has one row per `PA_DASHBOARDCONTENT_ID`. | unique: not run |
| CON-5476 | `ADEMPIERE__PA_DASHBOARDCONTENT`.`AD_CHART_ID` references ADEMPIERE__AD_CHART."AD_CHART_ID". | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID": not run |
| CON-5477 | `ADEMPIERE__PA_DASHBOARDCONTENT`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-5478 | `ADEMPIERE__PA_DASHBOARDCONTENT`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-5479 | `ADEMPIERE__PA_DASHBOARDCONTENT`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-5480 | `ADEMPIERE__PA_DASHBOARDCONTENT`.`AD_STATUSLINE_ID` references ADEMPIERE__AD_STATUSLINE."AD_STATUSLINE_ID". | relationships → ADEMPIERE__AD_STATUSLINE."AD_STATUSLINE_ID": not run |
| CON-5481 | `ADEMPIERE__PA_DASHBOARDCONTENT`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5482 | `ADEMPIERE__PA_DASHBOARDCONTENT`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-5483 | `ADEMPIERE__PA_DASHBOARDCONTENT`.`PA_GOAL_ID` references ADEMPIERE__PA_GOAL."PA_GOAL_ID". | relationships → ADEMPIERE__PA_GOAL."PA_GOAL_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_DASHBOARDCONTENT_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_DASHBOARDCONTENT` — [model page](../../target/silver/tables/adempiere__pa_dashboardcontent.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_dashboardcontent-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
