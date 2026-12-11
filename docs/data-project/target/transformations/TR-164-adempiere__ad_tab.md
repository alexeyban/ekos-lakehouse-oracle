---
title: "TR-164 ADEMPIERE__AD_TAB"
order: 563
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.6f350a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-164 ADEMPIERE__AD_TAB

|  |  |
|---|---|
| ID | TR-164 |
| Input | `bronze_idem_ADEMPIERE.AD_TAB` (from [ADEMPIERE.AD_TAB](../../source/tables/adempiere.ad_tab.md)) |
| Output | `silver_ADEMPIERE.AD_TAB` — [model page](../../target/silver/tables/adempiere__ad_tab.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TAB`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TAB_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TAB_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSINGLEROW` = computed as `CASE "ISSINGLEROW" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISINFOTAB` = computed as `CASE "ISINFOTAB" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISTRANSLATIONTAB` = computed as `CASE "ISTRANSLATIONTAB" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISREADONLY` = computed as `CASE "ISREADONLY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `HASTREE` = computed as `CASE "HASTREE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISSORTTAB` = computed as `CASE "ISSORTTAB" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISINSERTRECORD` = computed as `CASE "ISINSERTRECORD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISADVANCEDTAB` = computed as `CASE "ISADVANCEDTAB" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISLOOKUPONLYSELECTION` = computed as `CASE "ISLOOKUPONLYSELECTION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISALLOWADVANCEDLOOKUP` = computed as `CASE "ISALLOWADVANCEDLOOKUP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
22. (result) Pass through `AD_TAB_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_TABLE_ID`, `AD_WINDOW_ID` and 23 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-092 | `ADEMPIERE__AD_TAB`.`AD_TABTYPE`: accepted_values ['FORM', 'SORT'] (from application code). | accepted_values ['FORM', 'SORT']: not run |
| BR-093 | `ADEMPIERE__AD_TAB`.`ISHIGHVOLUME`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| BR-094 | `ADEMPIERE__AD_TAB`.`TREEDISPLAYEDON`: accepted_values ['B', 'D', 'M'] (from application code). | accepted_values ['B', 'D', 'M']: not run |
| CON-1017 | `silver_ADEMPIERE.AD_TAB`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_TAB_ID`, `AD_WINDOW_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `HASTREE`, `ISACTIVE`, `ISADVANCEDTAB`, `ISINSERTRECORD`, `ISREADONLY`, `ISSINGLEROW`, `ISSORTTAB`, `ISTRANSLATIONTAB`, `NAME`, `SEQNO`, `TABLEVEL`, `TREEDISPLAYEDON`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-1863 | `silver_ADEMPIERE.AD_TAB` has one row per `AD_TAB_ID`. | unique: not run |
| CON-3096 | `ADEMPIERE__AD_TAB`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-3097 | `ADEMPIERE__AD_TAB`.`AD_COLUMNSORTORDER_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3098 | `ADEMPIERE__AD_TAB`.`AD_COLUMNSORTYESNO_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3099 | `ADEMPIERE__AD_TAB`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3100 | `ADEMPIERE__AD_TAB`.`AD_CTXHELP_ID` references ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID". | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID": not run |
| CON-3101 | `ADEMPIERE__AD_TAB`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |
| CON-3102 | `ADEMPIERE__AD_TAB`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-3103 | `ADEMPIERE__AD_TAB`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3104 | `ADEMPIERE__AD_TAB`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3105 | `ADEMPIERE__AD_TAB`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-3106 | `ADEMPIERE__AD_TAB`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-3107 | `ADEMPIERE__AD_TAB`.`INCLUDED_TAB_ID` references ADEMPIERE__AD_TAB."AD_TAB_ID". | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID": not run |
| CON-3108 | `ADEMPIERE__AD_TAB`.`PARENT_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TAB_ID; rows deleted in the source (tombstones).
- 36 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_TAB` — [model page](../../target/silver/tables/adempiere__ad_tab.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_tab-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
