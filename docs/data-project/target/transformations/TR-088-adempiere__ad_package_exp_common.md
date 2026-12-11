---
title: "TR-088 ADEMPIERE__AD_PACKAGE_EXP_COMMON"
order: 487
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a0c667
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-088 ADEMPIERE__AD_PACKAGE_EXP_COMMON

|  |  |
|---|---|
| ID | TR-088 |
| Input | `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP_COMMON` (from [ADEMPIERE.AD_PACKAGE_EXP_COMMON](../../source/tables/adempiere.ad_package_exp_common.md)) |
| Output | `silver_ADEMPIERE.AD_PACKAGE_EXP_COMMON` — [model page](../../target/silver/tables/adempiere__ad_package_exp_common.md) |
| Type | deduplication, filter |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP_COMMON`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PACKAGE_EXP_COMMON_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PACKAGE_EXP_COMMON_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
10. (result) Pass through `AD_PACKAGE_EXP_COMMON_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `ISACTIVE`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_FORM_ID`, `AD_IMPFORMAT_ID`, `AD_REPORTVIEW_ID`, `AD_TABLE_ID` and 20 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1787 | `silver_ADEMPIERE.AD_PACKAGE_EXP_COMMON` has one row per `AD_PACKAGE_EXP_COMMON_ID`. | unique: not run |
| CON-2827 | `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-2828 | `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_IMPFORMAT_ID` references ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID". | relationships → ADEMPIERE__AD_IMPFORMAT."AD_IMPFORMAT_ID": not run |
| CON-2829 | `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_MENU_ID` references ADEMPIERE__AD_MENU."AD_MENU_ID". | relationships → ADEMPIERE__AD_MENU."AD_MENU_ID": not run |
| CON-2830 | `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-2831 | `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_REPORTVIEW_ID` references ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID". | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID": not run |
| CON-2832 | `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_ROLE_ID` references ADEMPIERE__AD_ROLE."AD_ROLE_ID". | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID": not run |
| CON-2833 | `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-2834 | `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-2835 | `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_WORKBENCH_ID` references ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID". | relationships → ADEMPIERE__AD_WORKBENCH."AD_WORKBENCH_ID": not run |
| CON-2836 | `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-941 | `silver_ADEMPIERE.AD_PACKAGE_EXP_COMMON`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PACKAGE_EXP_COMMON_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (8 columns): not run 8 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PACKAGE_EXP_COMMON_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PACKAGE_EXP_COMMON` — [model page](../../target/silver/tables/adempiere__ad_package_exp_common.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_package_exp_common-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
