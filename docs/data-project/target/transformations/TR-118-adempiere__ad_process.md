---
title: "TR-118 ADEMPIERE__AD_PROCESS"
order: 517
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.0930e3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-118 ADEMPIERE__AD_PROCESS

|  |  |
|---|---|
| ID | TR-118 |
| Input | `bronze_idem_ADEMPIERE.AD_PROCESS` (from [ADEMPIERE.AD_PROCESS](../../source/tables/adempiere.ad_process.md)) |
| Output | `silver_ADEMPIERE.AD_PROCESS` — [model page](../../target/silver/tables/adempiere__ad_process.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PROCESS`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISREPORT` = computed as `CASE "ISREPORT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISDIRECTPRINT` = computed as `CASE "ISDIRECTPRINT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISBETAFUNCTIONALITY` = computed as `CASE "ISBETAFUNCTIONALITY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `AD_PROCESS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `HELP`, `ACCESSLEVEL` and 19 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-064 | `ADEMPIERE__AD_PROCESS`.`ACCESSLEVEL`: accepted_values ['1', '2', '3', '4', '6', '7'] (from application code). | accepted_values ['1', '2', '3', '4', '6', '7']: not run |
| BR-065 | `ADEMPIERE__AD_PROCESS`.`ALLOWMULTIPLEEXECUTION`: accepted_values ['N', 'NA', 'P', 'PA', 'Y'] (from application code). | accepted_values ['N', 'NA', 'P', 'PA', 'Y']: not run |
| BR-066 | `ADEMPIERE__AD_PROCESS`.`EXECUTIONTYPE`: accepted_values ['B', 'F'] (from application code). | accepted_values ['B', 'F']: not run |
| BR-067 | `ADEMPIERE__AD_PROCESS`.`SHOWHELP`: accepted_values ['A', 'N', 'S', 'Y'] (from application code). | accepted_values ['A', 'N', 'S', 'Y']: not run |
| CON-1817 | `silver_ADEMPIERE.AD_PROCESS` has one row per `AD_PROCESS_ID`. | unique: not run |
| CON-2951 | `ADEMPIERE__AD_PROCESS`.`AD_CTXHELP_ID` references ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID". | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID": not run |
| CON-2952 | `ADEMPIERE__AD_PROCESS`.`AD_FORM_ID` references ADEMPIERE__AD_FORM."AD_FORM_ID". | relationships → ADEMPIERE__AD_FORM."AD_FORM_ID": not run |
| CON-2953 | `ADEMPIERE__AD_PROCESS`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-2954 | `ADEMPIERE__AD_PROCESS`.`AD_REPORTVIEW_ID` references ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID". | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID": not run |
| CON-2955 | `ADEMPIERE__AD_PROCESS`.`AD_WORKFLOW_ID` references ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID". | relationships → ADEMPIERE__AD_WORKFLOW."AD_WORKFLOW_ID": not run |
| CON-2956 | `ADEMPIERE__AD_PROCESS`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |
| CON-971 | `silver_ADEMPIERE.AD_PROCESS`: `ACCESSLEVEL`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `ALLOWMULTIPLEEXECUTION`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISBETAFUNCTIONALITY`, `ISREPORT`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (15 columns): not run 15 |

## Error handling

- No row is dropped by a filter.
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PROCESS` — [model page](../../target/silver/tables/adempiere__ad_process.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_process-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
