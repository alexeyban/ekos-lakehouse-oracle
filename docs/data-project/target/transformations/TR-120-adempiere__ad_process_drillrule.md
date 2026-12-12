---
title: "TR-120 ADEMPIERE__AD_PROCESS_DRILLRULE"
order: 519
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.038f5f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-120 ADEMPIERE__AD_PROCESS_DRILLRULE

How `silver_ADEMPIERE.AD_PROCESS_DRILLRULE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-120 |
| Input | `bronze_idem_ADEMPIERE.AD_PROCESS_DRILLRULE` (from [ADEMPIERE.AD_PROCESS_DRILLRULE](../../source/data-model/ad/ad_process_drillrule.md)) |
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
| CON-068 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`SHOWHELP`: accepted values `A` Ask user (for future use), `N` Don&#039;t show help, `S` Run silently - Take Defaults, `Y` Show Help (from application code). | accepted values `A` Ask user (for future use), `N` Don&#039;t show help, `S` Run silently - Take Defaults, `Y` Show Help: not run |
| CON-1514 | `silver_ADEMPIERE.AD_PROCESS_DRILLRULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PROCESS_DRILLRULE_ID`, `AD_PROCESS_ID`, `AD_PROCESS_PARA_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISVALID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2360 | `silver_ADEMPIERE.AD_PROCESS_DRILLRULE` has one row per `AD_PROCESS_DRILLRULE_ID`. | unique: not run |
| CON-3502 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-3503 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-3504 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`AD_PROCESS_PARA_ID` references ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID". | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID": not run |
| CON-3505 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`AD_REPORTVIEW_ID` references ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID". | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID": not run |
| CON-3506 | `ADEMPIERE__AD_PROCESS_DRILLRULE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PROCESS_DRILLRULE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PROCESS_DRILLRULE` — [model page](../../target/silver/tables/adempiere__ad_process_drillrule.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_process_drillrule-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
