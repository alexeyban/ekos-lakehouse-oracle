---
title: "TR-415 ADEMPIERE__C_CYCLEPHASE"
order: 814
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.547c09
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-415 ADEMPIERE__C_CYCLEPHASE

|  |  |
|---|---|
| ID | TR-415 |
| Input | `bronze_idem_ADEMPIERE.C_CYCLEPHASE` (from [ADEMPIERE.C_CYCLEPHASE](../../source/tables/adempiere.c_cyclephase.md)) |
| Output | `silver_ADEMPIERE.C_CYCLEPHASE` — [model page](../../target/silver/tables/adempiere__c_cyclephase.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CYCLEPHASE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_CYCLESTEP_ID`, `C_PHASE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_CYCLESTEP_ID`, `C_PHASE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_CYCLESTEP_ID`, `C_PHASE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_CYCLEPHASE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1267 | `silver_ADEMPIERE.C_CYCLEPHASE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CYCLESTEP_ID`, `C_PHASE_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2111 | `silver_ADEMPIERE.C_CYCLEPHASE` has one row per `C_CYCLESTEP_ID`, `C_PHASE_ID`. | unique combination (C_CYCLESTEP_ID, C_PHASE_ID): not run |
| CON-4070 | `ADEMPIERE__C_CYCLEPHASE`.`C_CYCLESTEP_ID` references ADEMPIERE__C_CYCLESTEP."C_CYCLESTEP_ID". | relationships → ADEMPIERE__C_CYCLESTEP."C_CYCLESTEP_ID": not run |
| CON-4071 | `ADEMPIERE__C_CYCLEPHASE`.`C_PHASE_ID` references ADEMPIERE__C_PHASE."C_PHASE_ID". | relationships → ADEMPIERE__C_PHASE."C_PHASE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_CYCLESTEP_ID, C_PHASE_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CYCLEPHASE` — [model page](../../target/silver/tables/adempiere__c_cyclephase.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_cyclephase-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
