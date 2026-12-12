---
title: "TR-416 ADEMPIERE__C_CYCLESTEP"
order: 815
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.77bd17
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-416 ADEMPIERE__C_CYCLESTEP

How `silver_ADEMPIERE.C_CYCLESTEP` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-416 |
| Input | `bronze_idem_ADEMPIERE.C_CYCLESTEP` (from [ADEMPIERE.C_CYCLESTEP](../../source/data-model/c/c_cyclestep.md)) |
| Output | `silver_ADEMPIERE.C_CYCLESTEP` — [model page](../../target/silver/tables/adempiere__c_cyclestep.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_CYCLESTEP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_CYCLESTEP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_CYCLESTEP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_CYCLESTEP_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_CYCLE_ID`, `SEQNO`, `RELATIVEWEIGHT`, `NAME`, `C_CYCLESTEP_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1809 | `silver_ADEMPIERE.C_CYCLESTEP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CYCLESTEP_ID`, `C_CYCLE_ID`, `ISACTIVE`, `NAME`, `RELATIVEWEIGHT`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2653 | `silver_ADEMPIERE.C_CYCLESTEP` has one row per `C_CYCLESTEP_ID`. | unique: not run |
| CON-4613 | `ADEMPIERE__C_CYCLESTEP`.`C_CYCLE_ID` references ADEMPIERE__C_CYCLE."C_CYCLE_ID". | relationships → ADEMPIERE__C_CYCLE."C_CYCLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_CYCLESTEP_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_CYCLESTEP` — [model page](../../target/silver/tables/adempiere__c_cyclestep.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_cyclestep-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
