---
title: "TR-450 ADEMPIERE__C_NONBUSINESSDAY"
order: 849
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f9ee5e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-450 ADEMPIERE__C_NONBUSINESSDAY

How `silver_ADEMPIERE.C_NONBUSINESSDAY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-450 |
| Input | `bronze_idem_ADEMPIERE.C_NONBUSINESSDAY` (from [ADEMPIERE.C_NONBUSINESSDAY](../../source/data-model/c/c_nonbusinessday.md)) |
| Output | `silver_ADEMPIERE.C_NONBUSINESSDAY` — [model page](../../target/silver/tables/adempiere__c_nonbusinessday.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_NONBUSINESSDAY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_NONBUSINESSDAY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_NONBUSINESSDAY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `C_NONBUSINESSDAY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DATE1`, `C_CALENDAR_ID`, `C_NONBUSINESSDAY_UU`, `C_COUNTRY_ID`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1843 | `silver_ADEMPIERE.C_NONBUSINESSDAY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_CALENDAR_ID`, `C_NONBUSINESSDAY_ID`, `DATE1`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2687 | `silver_ADEMPIERE.C_NONBUSINESSDAY` has one row per `C_NONBUSINESSDAY_ID`. | unique: not run |
| CON-4769 | `ADEMPIERE__C_NONBUSINESSDAY`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-4770 | `ADEMPIERE__C_NONBUSINESSDAY`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4771 | `ADEMPIERE__C_NONBUSINESSDAY`.`C_CALENDAR_ID` references ADEMPIERE__C_CALENDAR."C_CALENDAR_ID". | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID": not run |
| CON-4772 | `ADEMPIERE__C_NONBUSINESSDAY`.`C_COUNTRY_ID` references ADEMPIERE__C_COUNTRY."C_COUNTRY_ID". | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_NONBUSINESSDAY_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_NONBUSINESSDAY` — [model page](../../target/silver/tables/adempiere__c_nonbusinessday.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_nonbusinessday-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
