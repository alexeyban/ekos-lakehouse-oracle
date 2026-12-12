---
title: "TR-098 ADEMPIERE__AD_PINSTANCE"
order: 497
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.688c33
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-098 ADEMPIERE__AD_PINSTANCE

How `silver_ADEMPIERE.AD_PINSTANCE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-098 |
| Input | `bronze_idem_ADEMPIERE.AD_PINSTANCE` (from [ADEMPIERE.AD_PINSTANCE](../../source/data-model/ad/ad_pinstance.md)) |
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
| CON-051 | `ADEMPIERE__AD_PINSTANCE`.`NOTIFICATIONTYPE`: accepted values `B` EMail+Notice, `E` EMail, `N` Notice, `X` None (from application code). | accepted values `B` EMail+Notice, `E` EMail, `N` Notice, `X` None: not run |
| CON-1492 | `silver_ADEMPIERE.AD_PINSTANCE`: `AD_PINSTANCE_ID`, `AD_PROCESS_ID`, `CREATED`, `ISPROCESSING`, `RECORD_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (7 columns): not run 7 |
| CON-2338 | `silver_ADEMPIERE.AD_PINSTANCE` has one row per `AD_PINSTANCE_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__AD_PINSTANCE`.`AD_LANGUAGE_ID` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE_ID" on `AD_LANGUAGE_ID`, `AD_PRINTFORMAT_ID`, `AD_PROCESS_ID`, `AD_SESSION_ID`, `AD_TABLE_ID`, `AD_USER_ID` (CON-3407 to CON-3412; tests: not run 6).

## Error handling

- No row is dropped by a filter.
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PINSTANCE` — [model page](../../target/silver/tables/adempiere__ad_pinstance.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_pinstance-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
