---
title: "TR-089 ADEMPIERE__AD_PACKAGE_EXP_DETAIL"
order: 488
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7ec143
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-089 ADEMPIERE__AD_PACKAGE_EXP_DETAIL

|  |  |
|---|---|
| ID | TR-089 |
| Input | `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP_DETAIL` (from [ADEMPIERE.AD_PACKAGE_EXP_DETAIL](../../source/tables/adempiere.ad_package_exp_detail.md)) |
| Output | `silver_ADEMPIERE.AD_PACKAGE_EXP_DETAIL` — [model page](../../target/silver/tables/adempiere__ad_package_exp_detail.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP_DETAIL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PACKAGE_EXP_DETAIL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PACKAGE_EXP_DETAIL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_PACKAGE_EXP_DETAIL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_FORM_ID`, `AD_IMPFORMAT_ID`, `AD_MENU_ID`, `AD_PROCESS_ID`, `AD_ROLE_ID` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-047 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`DBTYPE`: accepted_values ['ALL', 'DB2', 'Firebird', 'MySQL', 'Oracle', 'Postgres', 'SQL', 'Sybase'] (from application code). | accepted_values ['ALL', 'DB2', 'Firebird', 'MySQL', 'Oracle', 'Postgres', 'SQL', 'Sybase']: not run |
| BR-048 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`RELEASENO`: accepted_values ['Release 2.5.2a', 'Release 2.5.2b', 'Release 2.5.2c', 'Release 2.5.2d', 'Release 2.5.2e', 'Release 2.5.3a', 'Release 2.5.3b', 'Release 3.1.0', 'Release 3.2.0', 'Release 3.3.0', 'all'] (from application code). | accepted_values ['Release 2.5.2a', 'Release 2.5.2b', 'Release 2.5.2c', 'Release 2.5.2d', 'Release 2.5.2e', 'Release 2.5.3a', 'Release 2.5.3b', 'Release 3.1.0', 'Release 3.2.0', 'Release 3.3.0', 'all']: not run |
| BR-049 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`TYPE`: accepted_values ['B', 'C', 'D', 'DS', 'ET', 'F', 'IMP', 'IW', 'M', 'MSG', 'MV', 'P', 'PFT', 'R', 'REF', 'S', 'SCJ', 'SH', 'SNI', 'SQL', 'SQM', 'T', 'V', 'W', 'X'] (from application code). | accepted_values ['B', 'C', 'D', 'DS', 'ET', 'F', 'IMP', 'IW', 'M', 'MSG', 'MV', 'P', 'PFT', 'R', 'REF', 'S', 'SCJ', 'SH', 'SNI', 'SQL', 'SQM', 'T', 'V', 'W', 'X']: not run |
| CON-1788 | `silver_ADEMPIERE.AD_PACKAGE_EXP_DETAIL` has one row per `AD_PACKAGE_EXP_DETAIL_ID`. | unique: not run |
| CON-2837 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_ENTITYTYPE_ID` references ADEMPIERE__AD_ENTITYTYPE."AD_ENTITYTYPE_ID". | relationships → ADEMPIERE__AD_ENTITYTYPE."AD_ENTITYTYPE_ID": not run |
| CON-2838 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-2839 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_IMPFORMAT_ID` references ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID". | relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID": not run |
| CON-2840 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_INFOWINDOW_ID` references ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID". | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID": not run |
| CON-2841 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_MENU_ID` references ADEMPIERE__AD_MENU."AD_MENU_ID". | relationships → ADEMPIERE__AD_MENU."AD_MENU_ID": not run |
| CON-2842 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_MESSAGE_ID` references ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID". | relationships → ADEMPIERE__AD_MESSAGE."AD_MESSAGE_ID": not run |
| CON-2843 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_MODELVALIDATOR_ID` references ADEMPIERE__AD_MODELVALIDATOR."AD_MODELVALIDATOR_ID". | relationships → ADEMPIERE__AD_MODELVALIDATOR."AD_MODELVALIDATOR_ID": not run |
| CON-2844 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_PACKAGE_EXP_ID` references ADEMPIERE__AD_PACKAGE_EXP."AD_PACKAGE_EXP_ID". | relationships → ADEMPIERE__AD_PACKAGE_EXP."AD_PACKAGE_EXP_ID": not run |
| CON-2845 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-2846 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-2847 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-2848 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_REPORTVIEW_ID` references ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID". | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID": not run |
| CON-2849 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-2850 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-2851 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |
| CON-2852 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-2853 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_WORKBENCH_ID` references ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID". | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID": not run |
| CON-2854 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-942 | `silver_ADEMPIERE.AD_PACKAGE_EXP_DETAIL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PACKAGE_EXP_DETAIL_ID`, `AD_PACKAGE_EXP_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PROCESSING`, `TYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PACKAGE_EXP_DETAIL_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PACKAGE_EXP_DETAIL` — [model page](../../target/silver/tables/adempiere__ad_package_exp_detail.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_package_exp_detail-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
