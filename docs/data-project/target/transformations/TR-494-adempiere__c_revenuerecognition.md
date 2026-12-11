---
title: "TR-494 ADEMPIERE__C_REVENUERECOGNITION"
order: 893
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.c3baa8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-494 ADEMPIERE__C_REVENUERECOGNITION

|  |  |
|---|---|
| ID | TR-494 |
| Input | `bronze_idem_ADEMPIERE.C_REVENUERECOGNITION` (from [ADEMPIERE.C_REVENUERECOGNITION](../../source/tables/adempiere.c_revenuerecognition.md)) |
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
| BR-336 | `ADEMPIERE__C_REVENUERECOGNITION`.`RECOGNITIONFREQUENCY`: accepted_values ['M', 'Q', 'Y'] (from application code). | accepted_values ['M', 'Q', 'Y']: not run |
| CON-1346 | `silver_ADEMPIERE.C_REVENUERECOGNITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_REVENUERECOGNITION_ID`, `ISACTIVE`, `ISTIMEBASED`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2190 | `silver_ADEMPIERE.C_REVENUERECOGNITION` has one row per `C_REVENUERECOGNITION_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each C_REVENUERECOGNITION_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_REVENUERECOGNITION` — [model page](../../target/silver/tables/adempiere__c_revenuerecognition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_revenuerecognition-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
