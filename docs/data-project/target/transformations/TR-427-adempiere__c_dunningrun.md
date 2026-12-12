---
title: "TR-427 ADEMPIERE__C_DUNNINGRUN"
order: 826
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cc514a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-427 ADEMPIERE__C_DUNNINGRUN

How `silver_ADEMPIERE.C_DUNNINGRUN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-427 |
| Input | `bronze_idem_ADEMPIERE.C_DUNNINGRUN` (from [ADEMPIERE.C_DUNNINGRUN](../../source/data-model/c/c_dunningrun.md)) |
| Output | `silver_ADEMPIERE.C_DUNNINGRUN` — [model page](../../target/silver/tables/adempiere__c_dunningrun.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_DUNNINGRUN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_DUNNINGRUN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_DUNNINGRUN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_DUNNINGRUN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DUNNINGDATE`, `C_DUNNINGLEVEL_ID`, `SENDIT`, `DESCRIPTION`, `C_DUNNING_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1820 | `silver_ADEMPIERE.C_DUNNINGRUN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_DUNNINGRUN_ID`, `C_DUNNING_ID`, `DUNNINGDATE`, `ISACTIVE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2664 | `silver_ADEMPIERE.C_DUNNINGRUN` has one row per `C_DUNNINGRUN_ID`. | unique: not run |
| CON-4645 | `ADEMPIERE__C_DUNNINGRUN`.`C_DUNNINGLEVEL_ID` references ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID". | relationships → ADEMPIERE__C_DUNNINGLEVEL."C_DUNNINGLEVEL_ID": not run |
| CON-4646 | `ADEMPIERE__C_DUNNINGRUN`.`C_DUNNING_ID` references ADEMPIERE__C_DUNNING."C_DUNNING_ID". | relationships → ADEMPIERE__C_DUNNING."C_DUNNING_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_DUNNINGRUN_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_DUNNINGRUN` — [model page](../../target/silver/tables/adempiere__c_dunningrun.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_dunningrun-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
