---
title: "TR-736 ADEMPIERE__PA_DASHBOARDPREFERENCE"
order: 1135
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7bce96
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-736 ADEMPIERE__PA_DASHBOARDPREFERENCE

|  |  |
|---|---|
| ID | TR-736 |
| Input | `bronze_idem_ADEMPIERE.PA_DASHBOARDPREFERENCE` (from [ADEMPIERE.PA_DASHBOARDPREFERENCE](../../source/tables/adempiere.pa_dashboardpreference.md)) |
| Output | `silver_ADEMPIERE.PA_DASHBOARDPREFERENCE` — [model page](../../target/silver/tables/adempiere__pa_dashboardpreference.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_DASHBOARDPREFERENCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_DASHBOARDPREFERENCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_DASHBOARDPREFERENCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCOLLAPSEDBYDEFAULT` = computed as `CASE "ISCOLLAPSEDBYDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSHOWINDASHBOARD` = computed as `CASE "ISSHOWINDASHBOARD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_USER_ID`, `COLUMNNO`, `CREATED`, `CREATEDBY`, `LINE`, `PA_DASHBOARDCONTENT_ID`, `PA_DASHBOARDPREFERENCE_ID`, `UPDATED`, `UPDATEDBY` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1586 | `silver_ADEMPIERE.PA_DASHBOARDPREFERENCE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `FLEXGROW`, `ISACTIVE`, `ISCOLLAPSEDBYDEFAULT`, `ISSHOWINDASHBOARD`, `PA_DASHBOARDCONTENT_ID`, `PA_DASHBOARDPREFERENCE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2429 | `silver_ADEMPIERE.PA_DASHBOARDPREFERENCE` has one row per `PA_DASHBOARDPREFERENCE_ID`. | unique: not run |
| CON-5493 | `ADEMPIERE__PA_DASHBOARDPREFERENCE`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-5494 | `ADEMPIERE__PA_DASHBOARDPREFERENCE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5495 | `ADEMPIERE__PA_DASHBOARDPREFERENCE`.`PA_DASHBOARDCONTENT_ID` references ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID". | relationships → ADEMPIERE__PA_DASHBOARDCONTENT."PA_DASHBOARDCONTENT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_DASHBOARDPREFERENCE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_DASHBOARDPREFERENCE` — [model page](../../target/silver/tables/adempiere__pa_dashboardpreference.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_dashboardpreference-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
