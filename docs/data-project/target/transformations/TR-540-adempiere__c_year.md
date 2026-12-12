---
title: "TR-540 ADEMPIERE__C_YEAR"
order: 939
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.b2922e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-540 ADEMPIERE__C_YEAR

How `silver_ADEMPIERE.C_YEAR` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-540 |
| Input | `bronze_idem_ADEMPIERE.C_YEAR` (from [ADEMPIERE.C_YEAR](../../source/data-model/c/c_year.md)) |
| Output | `silver_ADEMPIERE.C_YEAR` — [model page](../../target/silver/tables/adempiere__c_year.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_YEAR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_YEAR_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_YEAR_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_YEAR_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `FISCALYEAR`, `DESCRIPTION`, `C_CALENDAR_ID`, `C_YEAR_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1933 | `silver_ADEMPIERE.C_YEAR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CALENDAR_ID`, `C_YEAR_ID`, `FISCALYEAR`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2777 | `silver_ADEMPIERE.C_YEAR` has one row per `C_YEAR_ID`. | unique: not run |
| CON-5168 | `ADEMPIERE__C_YEAR`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5169 | `ADEMPIERE__C_YEAR`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5170 | `ADEMPIERE__C_YEAR`.`C_CALENDAR_ID` references ADEMPIERE__C_CALENDAR."C_CALENDAR_ID". | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_YEAR_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_YEAR` — [model page](../../target/silver/tables/adempiere__c_year.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_year-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
