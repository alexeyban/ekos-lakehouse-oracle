---
title: "TR-473 ADEMPIERE__C_PERIODCONTROL"
order: 872
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.63bb13
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-473 ADEMPIERE__C_PERIODCONTROL

|  |  |
|---|---|
| ID | TR-473 |
| Input | `bronze_idem_ADEMPIERE.C_PERIODCONTROL` (from [ADEMPIERE.C_PERIODCONTROL](../../source/tables/adempiere.c_periodcontrol.md)) |
| Output | `silver_ADEMPIERE.C_PERIODCONTROL` — [model page](../../target/silver/tables/adempiere__c_periodcontrol.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_PERIODCONTROL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_PERIODCONTROL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_PERIODCONTROL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_PERIODCONTROL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_PERIOD_ID`, `DOCBASETYPE`, `PERIODSTATUS`, `PERIODACTION`, `C_PERIODCONTROL_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-317 | `ADEMPIERE__C_PERIODCONTROL`.`DOCBASETYPE`: accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO'] (from application code). | accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO']: not run |
| BR-318 | `ADEMPIERE__C_PERIODCONTROL`.`PERIODACTION`: accepted_values ['C', 'D', 'N', 'O', 'P'] (from application code). | accepted_values ['C', 'D', 'N', 'O', 'P']: not run |
| BR-319 | `ADEMPIERE__C_PERIODCONTROL`.`PERIODSTATUS`: accepted_values ['C', 'D', 'N', 'O', 'P'] (from application code). | accepted_values ['C', 'D', 'N', 'O', 'P']: not run |
| CON-1325 | `silver_ADEMPIERE.C_PERIODCONTROL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_PERIODCONTROL_ID`, `C_PERIOD_ID`, `DOCBASETYPE`, `ISACTIVE`, `PERIODACTION`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2169 | `silver_ADEMPIERE.C_PERIODCONTROL` has one row per `C_PERIODCONTROL_ID`. | unique: not run |
| CON-4383 | `ADEMPIERE__C_PERIODCONTROL`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_PERIODCONTROL_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_PERIODCONTROL` — [model page](../../target/silver/tables/adempiere__c_periodcontrol.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_periodcontrol-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
