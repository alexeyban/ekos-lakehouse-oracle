---
title: "TR-075 ADEMPIERE__AD_MENU"
order: 474
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.bfa9e0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-075 ADEMPIERE__AD_MENU

How `silver_ADEMPIERE.AD_MENU` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-075 |
| Input | `bronze_idem_ADEMPIERE.AD_MENU` (from [ADEMPIERE.AD_MENU](../../source/data-model/ad/ad_menu.md)) |
| Output | `silver_ADEMPIERE.AD_MENU` — [model page](../../target/silver/tables/adempiere__ad_menu.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_MENU`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISSUMMARY` = computed as `CASE "ISSUMMARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISSOTRX` = computed as `CASE "ISSOTRX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISREADONLY` = computed as `CASE "ISREADONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISCENTRALLYMAINTAINED` = computed as `CASE "ISCENTRALLYMAINTAINED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
10. (result) Pass through `AD_MENU_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `NAME`, `UPDATEDBY`, `DESCRIPTION`, `ACTION`, `AD_WINDOW_ID`, `AD_WORKFLOW_ID` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-042 | `ADEMPIERE__AD_MENU`.`ACTION`: accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form (from application code). | accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form: not run |
| CON-1469 | `silver_ADEMPIERE.AD_MENU`: `AD_CLIENT_ID`, `AD_MENU_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISREADONLY`, `ISSOTRX`, `ISSUMMARY`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2315 | `silver_ADEMPIERE.AD_MENU` has one row per `AD_MENU_ID`. | unique: not run |

- **10 foreign key rules** of one kind, like `ADEMPIERE__AD_MENU`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_FORM_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_TASK_ID`, `AD_WINDOW_ID`, `AD_WORKBENCH_ID`, `AD_WORKFLOW_ID`, `ENTITYTYPE` (CON-3326 to CON-3335; tests: not run 10).

## Error handling

- No row is dropped by a filter.
- 24 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_MENU` — [model page](../../target/silver/tables/adempiere__ad_menu.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_menu-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
