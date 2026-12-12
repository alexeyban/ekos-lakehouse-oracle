---
title: "TR-494 ADEMPIERE__C_REVENUERECOGNITION"
order: 893
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4bbf75
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-494 ADEMPIERE__C_REVENUERECOGNITION

How `silver_ADEMPIERE.C_REVENUERECOGNITION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-494 |
| Input | `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION` (from [ADEMPIERE.C_REVENUERECOGNITION](../../source/data-model/c/c_revenuerecognition.md)) |
| Output | `silver_ADEMPIERE.C_REVENUERECOGNITION` — [model page](../../target/silver/tables/adempiere__c_revenuerecognition.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `C_REVENUERECOGNITION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `C_REVENUERECOGNITION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTIMEBASED` = computed as `CASE "ISTIMEBASED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_REVENUERECOGNITION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `RECOGNITIONFREQUENCY`, `NOMONTHS`, `C_REVENUERECOGNITION_UU` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1887 | `silver_ADEMPIERE.C_REVENUERECOGNITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_REVENUERECOGNITION_ID`, `ISACTIVE`, `ISTIMEBASED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2731 | `silver_ADEMPIERE.C_REVENUERECOGNITION` has one row per `C_REVENUERECOGNITION_ID`. | unique: not run |
| CON-336 | `ADEMPIERE__C_REVENUERECOGNITION`.`RECOGNITIONFREQUENCY`: accepted values `M` Month, `Q` Quarter, `Y` Year (from application code). | accepted values `M` Month, `Q` Quarter, `Y` Year: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_REVENUERECOGNITION_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_REVENUERECOGNITION` — [model page](../../target/silver/tables/adempiere__c_revenuerecognition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_revenuerecognition-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
