---
title: "TR-472 ADEMPIERE__C_PERIOD"
order: 871
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.450bde
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-472 ADEMPIERE__C_PERIOD

|  |  |
|---|---|
| ID | TR-472 |
| Input | `bronze_idem_ADEMPIERE.C_PERIOD` (from [ADEMPIERE.C_PERIOD](../../source/tables/adempiere.c_period.md)) |
| Output | `silver_ADEMPIERE.C_PERIOD` — [model page](../../target/silver/tables/adempiere__c_period.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PERIOD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PERIOD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PERIOD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_PERIOD_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `PERIODNO`, `C_YEAR_ID`, `STARTDATE`, `ENDDATE` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-316 | `ADEMPIERE__C_PERIOD`.`PERIODTYPE`: accepted_values ['A', 'S'] (from application code). | accepted_values ['A', 'S']: not run |
| CON-1324 | `silver_ADEMPIERE.C_PERIOD`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PERIOD_ID`, `C_YEAR_ID`, `ISACTIVE`, `NAME`, `PERIODNO`, `PERIODTYPE`, `STARTDATE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2168 | `silver_ADEMPIERE.C_PERIOD` has one row per `C_PERIOD_ID`. | unique: not run |
| CON-4380 | `ADEMPIERE__C_PERIOD`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4381 | `ADEMPIERE__C_PERIOD`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4382 | `ADEMPIERE__C_PERIOD`.`C_YEAR_ID` references ADEMPIERE__C_YEAR."C_YEAR_ID". | relationships → ADEMPIERE__C_YEAR."C_YEAR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PERIOD_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PERIOD` — [model page](../../target/silver/tables/adempiere__c_period.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_period-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
