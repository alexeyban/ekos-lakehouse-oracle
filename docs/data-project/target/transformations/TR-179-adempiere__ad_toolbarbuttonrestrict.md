---
title: "TR-179 ADEMPIERE__AD_TOOLBARBUTTONRESTRICT"
order: 578
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.5e6b5d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-179 ADEMPIERE__AD_TOOLBARBUTTONRESTRICT

How `silver_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-179 |
| Input | `bronze_idem_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT` (from [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT](../../source/data-model/ad/ad_toolbarbuttonrestrict.md)) |
| Output | `silver_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT` — [model page](../../target/silver/tables/adempiere__ad_toolbarbuttonrestrict.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TOOLBARBUTTONRESTRICT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TOOLBARBUTTONRESTRICT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISEXCLUDE` = computed as `CASE "ISEXCLUDE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_ROLE_ID`, `AD_TOOLBARBUTTON_ID`, `AD_TOOLBARBUTTONRESTRICT_ID`, `AD_WINDOW_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_TOOLBARBUTTONRESTRICT_UU` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-103 | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT`.`ACTION`: accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form (from application code). | accepted values `B` Workbench, `D` Detail, `F` WorkFlow, `I` Info, `P` Process, `R` Report, `T` Task, `W` Window, `X` Form: not run |
| CON-1573 | `silver_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT`: `ACTION`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TOOLBARBUTTONRESTRICT_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISEXCLUDE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2418 | `silver_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT` has one row per `AD_TOOLBARBUTTONRESTRICT_ID`. | unique: not run |
| CON-3697 | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3698 | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-3699 | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT`.`AD_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-3700 | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT`.`AD_TOOLBARBUTTON_ID` references ADEMPIERE__AD_TOOLBARBUTTON."AD_TOOLBARBUTTON_ID". | relationships → ADEMPIERE__AD_TOOLBARBUTTON."AD_TOOLBARBUTTON_ID": not run |
| CON-3701 | `ADEMPIERE__AD_TOOLBARBUTTONRESTRICT`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TOOLBARBUTTONRESTRICT_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT` — [model page](../../target/silver/tables/adempiere__ad_toolbarbuttonrestrict.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_toolbarbuttonrestrict-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
