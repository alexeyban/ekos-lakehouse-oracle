---
title: "TR-178 ADEMPIERE__AD_TOOLBARBUTTON"
order: 577
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d81e96
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-178 ADEMPIERE__AD_TOOLBARBUTTON

How `silver_ADEMPIERE.AD_TOOLBARBUTTON` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-178 |
| Input | `bronze_idem_ADEMPIERE.AD_TOOLBARBUTTON` (from [ADEMPIERE.AD_TOOLBARBUTTON](../../source/data-model/ad/ad_toolbarbutton.md)) |
| Output | `silver_ADEMPIERE.AD_TOOLBARBUTTON` — [model page](../../target/silver/tables/adempiere__ad_toolbarbutton.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TOOLBARBUTTON`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TOOLBARBUTTON_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TOOLBARBUTTON_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCUSTOMIZATION` = computed as `CASE "ISCUSTOMIZATION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISADVANCEDBUTTON` = computed as `CASE "ISADVANCEDBUTTON" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISADDSEPARATOR` = computed as `CASE "ISADDSEPARATOR" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISSHOWMORE` = computed as `CASE "ISSHOWMORE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
15. (result) Pass through `ACTIONCLASSNAME`, `ACTIONNAME`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TOOLBARBUTTON_ID`, `CLASSNAME`, `COMPONENTNAME`, `CREATED`, `CREATEDBY`, `KEYSTROKE_KEYCODE`, `KEYSTROKE_MODIFIERS`, `NAME` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-102 | `ADEMPIERE__AD_TOOLBARBUTTON`.`ACTION`: accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form (from application code). | accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form: not run |
| CON-1572 | `silver_ADEMPIERE.AD_TOOLBARBUTTON`: `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TOOLBARBUTTON_ID`, `COMPONENTNAME`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISADDSEPARATOR`, `ISADVANCEDBUTTON`, `ISCUSTOMIZATION`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (15 columns): not run 15 |
| CON-2417 | `silver_ADEMPIERE.AD_TOOLBARBUTTON` has one row per `AD_TOOLBARBUTTON_ID`. | unique: not run |
| CON-3694 | `ADEMPIERE__AD_TOOLBARBUTTON`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3695 | `ADEMPIERE__AD_TOOLBARBUTTON`.`AD_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-3696 | `ADEMPIERE__AD_TOOLBARBUTTON`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TOOLBARBUTTON_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TOOLBARBUTTON` — [model page](../../target/silver/tables/adempiere__ad_toolbarbutton.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_toolbarbutton-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
