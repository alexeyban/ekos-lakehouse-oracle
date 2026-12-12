---
title: "TR-733 ADEMPIERE__PA_DASHBOARDCONTENT"
order: 1132
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f6bbcc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-733 ADEMPIERE__PA_DASHBOARDCONTENT

How `silver_ADEMPIERE.PA_DASHBOARDCONTENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-733 |
| Input | `bronze_idem_ADEMPIERE.PA_DASHBOARDCONTENT` (from [ADEMPIERE.PA_DASHBOARDCONTENT](../../source/data-model/pa/pa_dashboardcontent.md)) |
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
9. 8 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISCOLLAPSIBLE`, `ISSHOWINDASHBOARD`, `ISEMBEDREPORTCONTENT`, `ISCOLLAPSEDBYDEFAULT`, `ISSHOWINLOGIN`, `ISSHOWTITLE`, `ISMAXIMIZABLE`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_DASHBOARDCONTENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `AD_WINDOW_ID`, `DESCRIPTION`, `HTML`, `LINE` and 13 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2124 | `silver_ADEMPIERE.PA_DASHBOARDCONTENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCOLLAPSEDBYDEFAULT`, `ISCOLLAPSIBLE`, `ISEMBEDREPORTCONTENT`, `ISMAXIMIZABLE`, `ISSHOWINDASHBOARD`, `ISSHOWTITLE`, `NAME`, `PA_DASHBOARDCONTENT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2967 | `silver_ADEMPIERE.PA_DASHBOARDCONTENT` has one row per `PA_DASHBOARDCONTENT_ID`. | unique: not run |
| CON-448 | `ADEMPIERE__PA_DASHBOARDCONTENT`.`GOALDISPLAY`: accepted values `C` Chart, `G` Gauge Indicator, `T` HTML Table (from application code). | accepted values `C` Chart, `G` Gauge Indicator, `T` HTML Table: not run |

- **8 foreign key rules** of one kind, like `ADEMPIERE__PA_DASHBOARDCONTENT`.`AD_CHART_ID` references ADEMPIERE__AD_CHART."AD_CHART_ID" on `AD_CHART_ID`, `AD_PRINTFORMAT_ID`, `AD_PROCESS_ID`, `AD_ROLE_ID`, `AD_STATUSLINE_ID`, `AD_USER_ID`, `AD_WINDOW_ID`, `PA_GOAL_ID` (CON-6017 to CON-6024; tests: not run 8).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_DASHBOARDCONTENT_ID; rows deleted in the source (tombstones).
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_DASHBOARDCONTENT` — [model page](../../target/silver/tables/adempiere__pa_dashboardcontent.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_dashboardcontent-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
