---
title: "TR-120 ADEMPIERE__AD_PROCESS_DRILLRULE"
order: 519
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.534111
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-120 ADEMPIERE__AD_PROCESS_DRILLRULE

|  |  |
|---|---|
| ID | TR-120 |
| Input | `bronze_idem_ADEMPIERE.AD_PROCESS_DRILLRULE` (from [ADEMPIERE.AD_PROCESS_DRILLRULE](../../source/tables/adempiere.ad_process_drillrule.md)) |
| Output | `silver_ADEMPIERE.AD_PROCESS_DRILLRULE` — [model page](../../target/silver/tables/adempiere__ad_process_drillrule.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PROCESS_DRILLRULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PROCESS_DRILLRULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PROCESS_DRILLRULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISVALID` = computed as `CASE "ISVALID" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_PROCESS_DRILLRULE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `SHOWHELP`, `AD_PROCESS_ID`, `AD_TABLE_ID` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-068 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`SHOWHELP`: accepted_values ['A', 'N', 'S', 'Y'] (from application code). | accepted_values ['A', 'N', 'S', 'Y']: not run |
| CON-1819 | `silver_ADEMPIERE.AD_PROCESS_DRILLRULE` has one row per `AD_PROCESS_DRILLRULE_ID`. | unique: not run |
| CON-2961 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-2962 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-2963 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`AD_PROCESS_PARA_ID` references ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID". | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID": not run |
| CON-2964 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`AD_REPORTVIEW_ID` references ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID". | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID": not run |
| CON-2965 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-973 | `silver_ADEMPIERE.AD_PROCESS_DRILLRULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_DRILLRULE_ID`, `AD_PROCESS_ID`, `AD_PROCESS_PARA_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISVALID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PROCESS_DRILLRULE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PROCESS_DRILLRULE` — [model page](../../target/silver/tables/adempiere__ad_process_drillrule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_process_drillrule-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
