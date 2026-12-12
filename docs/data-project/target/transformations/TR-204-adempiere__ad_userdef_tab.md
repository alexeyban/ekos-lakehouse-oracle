---
title: "TR-204 ADEMPIERE__AD_USERDEF_TAB"
order: 603
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6d649e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-204 ADEMPIERE__AD_USERDEF_TAB

How `silver_ADEMPIERE.AD_USERDEF_TAB` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-204 |
| Input | `bronze_idem_ADEMPIERE.AD_USERDEF_TAB` (from [ADEMPIERE.AD_USERDEF_TAB](../../source/data-model/ad/ad_userdef_tab.md)) |
| Output | `silver_ADEMPIERE.AD_USERDEF_TAB` — [model page](../../target/silver/tables/adempiere__ad_userdef_tab.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERDEF_TAB`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERDEF_TAB_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERDEF_TAB_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISMULTIROWONLY` = computed as `CASE "ISMULTIROWONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISREADONLY` = computed as `CASE "ISREADONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISSINGLEROW` = computed as `CASE "ISSINGLEROW" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `AD_USERDEF_TAB_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USERDEF_WIN_ID`, `AD_TAB_ID`, `NAME`, `DESCRIPTION`, `HELP` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-124 | `ADEMPIERE__AD_USERDEF_TAB`.`ISALLOWADVANCEDLOOKUP`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-125 | `ADEMPIERE__AD_USERDEF_TAB`.`ISHIGHVOLUME`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-126 | `ADEMPIERE__AD_USERDEF_TAB`.`ISLOOKUPONLYSELECTION`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-1598 | `silver_ADEMPIERE.AD_USERDEF_TAB`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TAB_ID`, `AD_USERDEF_TAB_ID`, `AD_USERDEF_WIN_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISMULTIROWONLY`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2443 | `silver_ADEMPIERE.AD_USERDEF_TAB` has one row per `AD_USERDEF_TAB_ID`. | unique: not run |
| CON-3773 | `ADEMPIERE__AD_USERDEF_TAB`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3774 | `ADEMPIERE__AD_USERDEF_TAB`.`AD_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-3775 | `ADEMPIERE__AD_USERDEF_TAB`.`AD_USERDEF_WIN_ID` references ADEMPIERE__AD_USERDEF_WIN."AD_USERDEF_WIN_ID". | relationships → ADEMPIERE__AD_USERDEF_WIN."AD_USERDEF_WIN_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERDEF_TAB_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERDEF_TAB` — [model page](../../target/silver/tables/adempiere__ad_userdef_tab.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_userdef_tab-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
