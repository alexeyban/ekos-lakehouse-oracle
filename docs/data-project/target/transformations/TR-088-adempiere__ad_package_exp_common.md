---
title: "TR-088 ADEMPIERE__AD_PACKAGE_EXP_COMMON"
order: 487
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.9502e3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-088 ADEMPIERE__AD_PACKAGE_EXP_COMMON

How `silver_ADEMPIERE.AD_PACKAGE_EXP_COMMON` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-088 |
| Input | `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP_COMMON` (from [ADEMPIERE.AD_PACKAGE_EXP_COMMON](../../source/data-model/ad/ad_package_exp_common.md)) |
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
| CON-1482 | `silver_ADEMPIERE.AD_PACKAGE_EXP_COMMON`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PACKAGE_EXP_COMMON_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (8 columns): not run 8 |
| CON-2328 | `silver_ADEMPIERE.AD_PACKAGE_EXP_COMMON` has one row per `AD_PACKAGE_EXP_COMMON_ID`. | unique: not run |

- **10 foreign key rules** of one kind, like `ADEMPIERE__AD_PACKAGE_EXP_COMMON`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID" on `AD_FORM_ID`, `AD_IMPFORMAT_ID`, `AD_MENU_ID`, `AD_PROCESS_ID`, `AD_REPORTVIEW_ID`, `AD_ROLE_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `AD_WORKBENCH_ID`, `AD_WORKFLOW_ID` (CON-3368 to CON-3377; tests: not run 10).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PACKAGE_EXP_COMMON_ID; rows deleted in the source (tombstones).
- 19 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PACKAGE_EXP_COMMON` — [model page](../../target/silver/tables/adempiere__ad_package_exp_common.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_package_exp_common-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
