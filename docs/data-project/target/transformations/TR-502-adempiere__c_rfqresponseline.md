---
title: "TR-502 ADEMPIERE__C_RFQRESPONSELINE"
order: 901
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4dbdd4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-502 ADEMPIERE__C_RFQRESPONSELINE

How `silver_ADEMPIERE.C_RFQRESPONSELINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-502 |
| Input | `bronze_idem_ADEMPIERE.C_RFQRESPONSELINE` (from [ADEMPIERE.C_RFQRESPONSELINE](../../source/data-model/c/c_rfqresponseline.md)) |
| Output | `silver_ADEMPIERE.C_RFQRESPONSELINE` — [model page](../../target/silver/tables/adempiere__c_rfqresponseline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_RFQRESPONSELINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_RFQRESPONSELINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_RFQRESPONSELINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSELECTEDWINNER` = computed as `CASE "ISSELECTEDWINNER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `C_RFQRESPONSELINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_RFQLINE_ID`, `C_RFQRESPONSE_ID`, `DESCRIPTION`, `HELP`, `DATEWORKSTART` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1895 | `silver_ADEMPIERE.C_RFQRESPONSELINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_RFQLINE_ID`, `C_RFQRESPONSELINE_ID`, `C_RFQRESPONSE_ID`, `ISACTIVE`, `ISSELECTEDWINNER`, `ISSELFSERVICE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2739 | `silver_ADEMPIERE.C_RFQRESPONSELINE` has one row per `C_RFQRESPONSELINE_ID`. | unique: not run |
| CON-5050 | `ADEMPIERE__C_RFQRESPONSELINE`.`C_RFQLINE_ID` references ADEMPIERE__C_RFQLINE."C_RFQLINE_ID". | relationships → ADEMPIERE__C_RFQLINE."C_RFQLINE_ID": not run |
| CON-5051 | `ADEMPIERE__C_RFQRESPONSELINE`.`C_RFQRESPONSE_ID` references ADEMPIERE__C_RFQRESPONSE."C_RFQRESPONSE_ID". | relationships → ADEMPIERE__C_RFQRESPONSE."C_RFQRESPONSE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_RFQRESPONSELINE_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.C_RFQRESPONSELINE` — [model page](../../target/silver/tables/adempiere__c_rfqresponseline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_rfqresponseline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
