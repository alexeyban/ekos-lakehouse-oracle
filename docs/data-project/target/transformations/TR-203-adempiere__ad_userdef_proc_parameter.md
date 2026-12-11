---
title: "TR-203 ADEMPIERE__AD_USERDEF_PROC_PARAMETER"
order: 602
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.64bc2e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-203 ADEMPIERE__AD_USERDEF_PROC_PARAMETER

|  |  |
|---|---|
| ID | TR-203 |
| Input | `bronze_idem_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` (from [ADEMPIERE.AD_USERDEF_PROC_PARAMETER](../../source/tables/adempiere.ad_userdef_proc_parameter.md)) |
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
| BR-123 | `ADEMPIERE__AD_USERDEF_PROC_PARAMETER`.`ISMANDATORY`: accepted_values ['N', 'Y'] (from application code). | accepted_values ['N', 'Y']: not run |
| CON-1056 | `silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_PARA_ID`, `AD_USERDEF_PROC_ID`, `AD_USERDEF_PROC_PARAMETER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-1901 | `silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` has one row per `AD_USERDEF_PROC_PARAMETER_ID`. | unique: not run |
| CON-3226 | `ADEMPIERE__AD_USERDEF_PROC_PARAMETER`.`AD_FIELDGROUP_ID` references ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID". | relationships → ADEMPIERE__AD_FIELDGROUP."AD_FIELDGROUP_ID": not run |
| CON-3227 | `ADEMPIERE__AD_USERDEF_PROC_PARAMETER`.`AD_PROCESS_PARA_ID` references ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID". | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID": not run |
| CON-3228 | `ADEMPIERE__AD_USERDEF_PROC_PARAMETER`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3229 | `ADEMPIERE__AD_USERDEF_PROC_PARAMETER`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-3230 | `ADEMPIERE__AD_USERDEF_PROC_PARAMETER`.`AD_USERDEF_PROC_ID` references ADEMPIERE__AD_USERDEF_PROC."AD_USERDEF_PROC_ID". | relationships → ADEMPIERE__AD_USERDEF_PROC."AD_USERDEF_PROC_ID": not run |
| CON-3231 | `ADEMPIERE__AD_USERDEF_PROC_PARAMETER`.`AD_VAL_RULE_ID` references ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID". | relationships → ADEMPIERE__AD_VAL_RULE."AD_VAL_RULE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_USERDEF_PROC_PARAMETER_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_USERDEF_PROC_PARAMETER` — [model page](../../target/silver/tables/adempiere__ad_userdef_proc_parameter.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_userdef_proc_parameter-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
