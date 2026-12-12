---
title: "TR-801 ADEMPIERE__R_REQUESTPROCESSOR"
order: 1200
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.ce354e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-801 ADEMPIERE__R_REQUESTPROCESSOR

How `silver_ADEMPIERE.R_REQUESTPROCESSOR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-801 |
| Input | `bronze_idem_ADEMPIERE.R_REQUESTPROCESSOR` (from [ADEMPIERE.R_REQUESTPROCESSOR](../../source/data-model/r/r_requestprocessor.md)) |
| Output | `silver_ADEMPIERE.R_REQUESTPROCESSOR` — [model page](../../target/silver/tables/adempiere__r_requestprocessor.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.R_REQUESTPROCESSOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `R_REQUESTPROCESSOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `R_REQUESTPROCESSOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `R_REQUESTPROCESSOR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `FREQUENCY`, `FREQUENCYTYPE`, `DATELASTRUN` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2192 | `silver_ADEMPIERE.R_REQUESTPROCESSOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SCHEDULE_ID`, `CREATED`, `CREATEDBY`, `INACTIVITYALERTDAYS`, `ISACTIVE`, `KEEPLOGDAYS`, `NAME`, `OVERDUEALERTDAYS`, `OVERDUEASSIGNDAYS`, `REMINDDAYS`, `R_REQUESTPROCESSOR_ID`, `SUPERVISOR_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |
| CON-3035 | `silver_ADEMPIERE.R_REQUESTPROCESSOR` has one row per `R_REQUESTPROCESSOR_ID`. | unique: not run |
| CON-6356 | `ADEMPIERE__R_REQUESTPROCESSOR`.`AD_SCHEDULE_ID` references ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID". | relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID": not run |
| CON-6357 | `ADEMPIERE__R_REQUESTPROCESSOR`.`R_REQUESTTYPE_ID` references ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID". | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID": not run |
| CON-6358 | `ADEMPIERE__R_REQUESTPROCESSOR`.`SUPERVISOR_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each R_REQUESTPROCESSOR_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.R_REQUESTPROCESSOR` — [model page](../../target/silver/tables/adempiere__r_requestprocessor.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__r_requestprocessor-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
