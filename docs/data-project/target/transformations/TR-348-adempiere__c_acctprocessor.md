---
title: "TR-348 ADEMPIERE__C_ACCTPROCESSOR"
order: 747
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1d55bb
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-348 ADEMPIERE__C_ACCTPROCESSOR

How `silver_ADEMPIERE.C_ACCTPROCESSOR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-348 |
| Input | `bronze_idem_ADEMPIERE.C_ACCTPROCESSOR` (from [ADEMPIERE.C_ACCTPROCESSOR](../../source/data-model/c/c_acctprocessor.md)) |
| Output | `silver_ADEMPIERE.C_ACCTPROCESSOR` — [model page](../../target/silver/tables/adempiere__c_acctprocessor.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ACCTPROCESSOR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_ACCTPROCESSOR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_ACCTPROCESSOR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_ACCTPROCESSOR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `FREQUENCYTYPE`, `FREQUENCY`, `DATELASTRUN` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1741 | `silver_ADEMPIERE.C_ACCTPROCESSOR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_SCHEDULE_ID`, `CREATED`, `CREATEDBY`, `C_ACCTPROCESSOR_ID`, `ISACTIVE`, `KEEPLOGDAYS`, `NAME`, `SUPERVISOR_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2585 | `silver_ADEMPIERE.C_ACCTPROCESSOR` has one row per `C_ACCTPROCESSOR_ID`. | unique: not run |
| CON-4226 | `ADEMPIERE__C_ACCTPROCESSOR`.`AD_SCHEDULE_ID` references ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID". | relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID": not run |
| CON-4227 | `ADEMPIERE__C_ACCTPROCESSOR`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-4228 | `ADEMPIERE__C_ACCTPROCESSOR`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4229 | `ADEMPIERE__C_ACCTPROCESSOR`.`SUPERVISOR_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_ACCTPROCESSOR_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_ACCTPROCESSOR` — [model page](../../target/silver/tables/adempiere__c_acctprocessor.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_acctprocessor-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
