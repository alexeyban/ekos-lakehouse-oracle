---
title: "TR-172 ADEMPIERE__AD_TAB_CUSTOMIZATION"
order: 571
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.abaf9e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-172 ADEMPIERE__AD_TAB_CUSTOMIZATION

How `silver_ADEMPIERE.AD_TAB_CUSTOMIZATION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-172 |
| Input | `bronze_idem_ADEMPIERE.AD_TAB_CUSTOMIZATION` (from [ADEMPIERE.AD_TAB_CUSTOMIZATION](../../source/data-model/ad/ad_tab_customization.md)) |
| Output | `silver_ADEMPIERE.AD_TAB_CUSTOMIZATION` — [model page](../../target/silver/tables/adempiere__ad_tab_customization.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TAB_CUSTOMIZATION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TAB_CUSTOMIZATION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TAB_CUSTOMIZATION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISQUICKFORM` = computed as `CASE "ISQUICKFORM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TAB_CUSTOMIZATION_ID`, `AD_TAB_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `CUSTOM`, `UPDATED`, `UPDATEDBY`, `AD_TAB_CUSTOMIZATION_UU`, `ISDISPLAYEDGRID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-099 | `ADEMPIERE__AD_TAB_CUSTOMIZATION`.`ISAUTOHIDEEMPTYCOLUMN`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-100 | `ADEMPIERE__AD_TAB_CUSTOMIZATION`.`ISDISPLAYEDGRID`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-1566 | `silver_ADEMPIERE.AD_TAB_CUSTOMIZATION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TAB_CUSTOMIZATION_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `CUSTOM`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2411 | `silver_ADEMPIERE.AD_TAB_CUSTOMIZATION` has one row per `AD_TAB_CUSTOMIZATION_ID`. | unique: not run |
| CON-3677 | `ADEMPIERE__AD_TAB_CUSTOMIZATION`.`AD_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-3678 | `ADEMPIERE__AD_TAB_CUSTOMIZATION`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TAB_CUSTOMIZATION_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TAB_CUSTOMIZATION` — [model page](../../target/silver/tables/adempiere__ad_tab_customization.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_tab_customization-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
