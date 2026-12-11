---
title: "TR-098 ADEMPIERE__AD_PINSTANCE"
order: 497
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7556f4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-098 ADEMPIERE__AD_PINSTANCE

|  |  |
|---|---|
| ID | TR-098 |
| Input | `bronze_idem_ADEMPIERE.AD_PINSTANCE` (from [ADEMPIERE.AD_PINSTANCE](../../source/tables/adempiere.ad_pinstance.md)) |
| Output | `silver_ADEMPIERE.AD_PINSTANCE` — [model page](../../target/silver/tables/adempiere__ad_pinstance.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PINSTANCE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISPROCESSING` = computed as `CASE "ISPROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISRUNASJOB` = computed as `CASE "ISRUNASJOB" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISSUMMARY` = computed as `CASE "ISSUMMARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `AD_PINSTANCE_ID`, `AD_PROCESS_ID`, `RECORD_ID`, `CREATED`, `AD_USER_ID`, `UPDATED`, `RESULT`, `ERRORMSG`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATEDBY`, `UPDATEDBY` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-051 | `ADEMPIERE__AD_PINSTANCE`.`NOTIFICATIONTYPE`: accepted_values ['B', 'E', 'N', 'X'] (from application code). | accepted_values ['B', 'E', 'N', 'X']: not run |
| CON-1797 | `silver_ADEMPIERE.AD_PINSTANCE` has one row per `AD_PINSTANCE_ID`. | unique: not run |
| CON-2866 | `ADEMPIERE__AD_PINSTANCE`.`AD_LANGUAGE_ID` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE_ID". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE_ID": not run |
| CON-2867 | `ADEMPIERE__AD_PINSTANCE`.`AD_PRINTFORMAT_ID` references ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID". | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID": not run |
| CON-2868 | `ADEMPIERE__AD_PINSTANCE`.`AD_PROCESS_ID` references ADEMPIERE__AD_PROCESS."AD_PROCESS_ID". | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID": not run |
| CON-2869 | `ADEMPIERE__AD_PINSTANCE`.`AD_SESSION_ID` references ADEMPIERE__AD_SESSION."AD_SESSION_ID". | relationships → ADEMPIERE__AD_SESSION."AD_SESSION_ID": not run |
| CON-2870 | `ADEMPIERE__AD_PINSTANCE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-2871 | `ADEMPIERE__AD_PINSTANCE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-951 | `silver_ADEMPIERE.AD_PINSTANCE`: `AD_PINSTANCE_ID`, `AD_PROCESS_ID`, `CREATED`, `ISPROCESSING`, `RECORD_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (7 columns): not run 7 |

## Error handling

- No row is dropped by a filter.
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PINSTANCE` — [model page](../../target/silver/tables/adempiere__ad_pinstance.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_pinstance-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
