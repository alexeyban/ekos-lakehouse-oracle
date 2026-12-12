---
title: "TR-203 ADEMPIERE__AD_USERDEF_PROC_PARAMETER"
order: 602
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.91c1ae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-203 ADEMPIERE__AD_USERDEF_PROC_PARAMETER

How `silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-203 |
| Input | `bronze_idem_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` (from [ADEMPIERE.AD_USERDEF_PROC_PARAMETER](../../source/data-model/ad/ad_userdef_proc_parameter.md)) |
| Output | `silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` — [model page](../../target/silver/tables/adempiere__ad_userdef_proc_parameter.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_USERDEF_PROC_PARAMETER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_USERDEF_PROC_PARAMETER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_USERDEF_PROC_PARAMETER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDISPLAYED` = computed as `CASE "ISDISPLAYED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISRANGE` = computed as `CASE "ISRANGE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_USERDEF_PROC_PARAMETER_ID`, `AD_USERDEF_PROC_PARAMETER_UU`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_USERDEF_PROC_ID`, `DESCRIPTION`, `HELP`, `DISPLAYLOGIC` and 17 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-123 | `ADEMPIERE__AD_USERDEF_PROC_PARAMETER`.`ISMANDATORY`: accepted values `N` No, `Y` Yes (from application code). | accepted values `N` No, `Y` Yes: not run |
| CON-1597 | `silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_PARA_ID`, `AD_USERDEF_PROC_ID`, `AD_USERDEF_PROC_PARAMETER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2442 | `silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` has one row per `AD_USERDEF_PROC_PARAMETER_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__AD_USERDEF_PROC_PARAMETER`.`AD_FIELDGROUP_ID` references ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID" on `AD_FIELDGROUP_ID`, `AD_PROCESS_PARA_ID`, `AD_REFERENCE_ID`, `AD_REFERENCE_VALUE_ID`, `AD_USERDEF_PROC_ID`, `AD_VAL_RULE_ID` (CON-3767 to CON-3772; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERDEF_PROC_PARAMETER_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` — [model page](../../target/silver/tables/adempiere__ad_userdef_proc_parameter.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_userdef_proc_parameter-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
