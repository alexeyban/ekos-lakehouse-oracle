---
title: "TR-420 ADEMPIERE__C_DOCBASEGROUPLINE"
order: 819
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.234a4c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-420 ADEMPIERE__C_DOCBASEGROUPLINE

|  |  |
|---|---|
| ID | TR-420 |
| Input | `bronze_idem_ADEMPIERE.C_DOCBASEGROUPLINE` (from [ADEMPIERE.C_DOCBASEGROUPLINE](../../source/tables/adempiere.c_docbasegroupline.md)) |
| Output | `silver_ADEMPIERE.C_DOCBASEGROUPLINE` — [model page](../../target/silver/tables/adempiere__c_docbasegroupline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DOCBASEGROUPLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_DOCBASEGROUPLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_DOCBASEGROUPLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `C_DOCBASEGROUPLINE_ID`, `C_DOCBASEGROUPLINE_UU`, `C_DOCBASEGROUP_ID`, `CREATED`, `CREATEDBY`, `DOCBASETYPE`, `UPDATED`, `UPDATEDBY`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-270 | `ADEMPIERE__C_DOCBASEGROUPLINE`.`DOCBASETYPE`: accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO'] (from application code). | accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO']: not run |
| CON-1272 | `silver_ADEMPIERE.C_DOCBASEGROUPLINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DOCBASEGROUPLINE_ID`, `C_DOCBASEGROUP_ID`, `DOCBASETYPE`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2116 | `silver_ADEMPIERE.C_DOCBASEGROUPLINE` has one row per `C_DOCBASEGROUPLINE_ID`. | unique: not run |
| CON-4082 | `ADEMPIERE__C_DOCBASEGROUPLINE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4083 | `ADEMPIERE__C_DOCBASEGROUPLINE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4084 | `ADEMPIERE__C_DOCBASEGROUPLINE`.`CREATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-4085 | `ADEMPIERE__C_DOCBASEGROUPLINE`.`C_DOCBASEGROUP_ID` references ADEMPIERE__C_DOCBASEGROUP."C_DOCBASEGROUP_ID". | relationships → ADEMPIERE__C_DOCBASEGROUP."C_DOCBASEGROUP_ID": not run |
| CON-4086 | `ADEMPIERE__C_DOCBASEGROUPLINE`.`UPDATEDBY` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_DOCBASEGROUPLINE_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_DOCBASEGROUPLINE` — [model page](../../target/silver/tables/adempiere__c_docbasegroupline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_docbasegroupline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
