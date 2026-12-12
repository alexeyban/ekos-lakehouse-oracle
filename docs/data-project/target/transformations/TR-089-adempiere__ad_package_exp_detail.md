---
title: "TR-089 ADEMPIERE__AD_PACKAGE_EXP_DETAIL"
order: 488
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.3f6d3c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-089 ADEMPIERE__AD_PACKAGE_EXP_DETAIL

How `silver_ADEMPIERE.AD_PACKAGE_EXP_DETAIL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-089 |
| Input | `bronze_idem_ADEMPIERE.AD_PACKAGE_EXP_DETAIL` (from [ADEMPIERE.AD_PACKAGE_EXP_DETAIL](../../source/data-model/ad/ad_package_exp_detail.md)) |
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
| CON-047 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`DBTYPE`: accepted values `ALL` All Database Types, `DB2` DB2, `Firebird` Firebird, `MySQL` MySQL, `Oracle` Oracle, `Postgres` Postgres, `SQL` SQL Server, `Sybase` Sybase (from application code). | accepted values `ALL` All Database Types, `DB2` DB2, `Firebird` Firebird, `MySQL` MySQL, `Oracle` Oracle, `Postgres` Postgres, `SQL` SQL Server, `Sybase` Sybase: not run |
| CON-048 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`RELEASENO`: accepted values `Release 2.5.2a` Release 2.5.2a, `Release 2.5.2b` Release 2.5.2b, `Release 2.5.2c` Release 2.5.2c, `Release 2.5.2d` Release 2.5.2d, `Release 2.5.2e` Release 2.5.2e, `Release 2.5.3a` Release 2.5.3a, `Release 2.5.3b` Release 2.5.3b, `Release 3.1.0` Release 3.1.0, `Release 3.2.0` Release 3.2.0, `Release 3.3.0` Release 3.3.0, `all` No specific release (from application code). | accepted values `Release 2.5.2a` Release 2.5.2a, `Release 2.5.2b` Release 2.5.2b, `Release 2.5.2c` Release 2.5.2c, `Release 2.5.2d` Release 2.5.2d, `Release 2.5.2e` Release 2.5.2e, `Release 2.5.3a` Release 2.5.3a, `Release 2.5.3b` Release 2.5.3b, `Release 3.1.0` Release 3.1.0, `Release 3.2.0` Release 3.2.0, `Release 3.3.0` Release 3.3.0, `all` No specific release: not run |
| CON-049 | `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`TYPE`: accepted values `B` Workbench, `C` File - Code or other, `D` Data, `DS` Data Single, `ET` Entity Type, `F` Workflow, `IMP` Import Format, `IW` Info Window, `M` Application or Module, `MSG` Message, `MV` Model Validator, `P` Process/Report, `PFT` PrintFormat, `R` ReportView, `REF` Reference, `S` Role, `SCJ` Script JSR223, `SH` Shell Script, `SNI` Code Snippet, `SQL` SQL Statement, `SQM` SQL Mandatory, `T` Table, `V` Dynamic Validation Rule, `W` Window, `X` Form (from application code). | accepted values `B` Workbench, `C` File - Code or other, `D` Data, `DS` Data Single, `ET` Entity Type, `F` Workflow, `IMP` Import Format, `IW` Info Window, `M` Application or Module, `MSG` Message, `MV` Model Validator, `P` Process/Report, `PFT` PrintFormat, `R` ReportView, `REF` Reference, `S` Role, `SCJ` Script JSR223, `SH` Shell Script, `SNI` Code Snippet, `SQL` SQL Statement, `SQM` SQL Mandatory, `T` Table, `V` Dynamic Validation Rule, `W` Window, `X` Form: not run |
| CON-1483 | `silver_ADEMPIERE.AD_PACKAGE_EXP_DETAIL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PACKAGE_EXP_DETAIL_ID`, `AD_PACKAGE_EXP_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PROCESSING`, `TYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2329 | `silver_ADEMPIERE.AD_PACKAGE_EXP_DETAIL` has one row per `AD_PACKAGE_EXP_DETAIL_ID`. | unique: not run |

- **18 foreign key rules** of one kind, like `ADEMPIERE__AD_PACKAGE_EXP_DETAIL`.`AD_ENTITYTYPE_ID` references ADEMPIERE__AD_ENTITYTYPE."AD_ENTITYTYPE_ID" on `AD_ENTITYTYPE_ID`, `AD_FORM_ID`, `AD_IMPFORMAT_ID`, `AD_INFOWINDOW_ID`, `AD_MENU_ID`, `AD_MESSAGE_ID`, `AD_MODELVALIDATOR_ID`, `AD_PACKAGE_EXP_ID`, `AD_PRINTFORMAT_ID`, `AD_PROCESS_ID`, `AD_REFERENCE_ID`, `AD_REPORTVIEW_ID`, `AD_ROLE_ID`, `AD_TABLE_ID`, `AD_VAL_RULE_ID`, `AD_WINDOW_ID`, `AD_WORKBENCH_ID`, `AD_WORKFLOW_ID` (CON-3378 to CON-3395; tests: not run 18).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PACKAGE_EXP_DETAIL_ID; rows deleted in the source (tombstones).
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PACKAGE_EXP_DETAIL` — [model page](../../target/silver/tables/adempiere__ad_package_exp_detail.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_package_exp_detail-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
