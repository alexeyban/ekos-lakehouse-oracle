---
title: "TR-289 ADEMPIERE__A_DEPRECIATION_METHOD"
order: 688
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.36475b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-289 ADEMPIERE__A_DEPRECIATION_METHOD

How `silver_ADEMPIERE.A_DEPRECIATION_METHOD` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-289 |
| Input | `bronze_idem_ADEMPIERE.A_DEPRECIATION_METHOD` (from [ADEMPIERE.A_DEPRECIATION_METHOD](../../source/data-model/a/a_depreciation_method.md)) |
| Output | `silver_ADEMPIERE.A_DEPRECIATION_METHOD` — [model page](../../target/silver/tables/adempiere__a_depreciation_method.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_DEPRECIATION_METHOD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_DEPRECIATION_METHOD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_DEPRECIATION_METHOD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `A_DEPRECIATION_METHOD_ID`, `NAME`, `AD_CLIENT_ID`, `CREATED`, `DEPRECIATIONTYPE`, `UPDATED`, `UPDATEDBY`, `TEXT`, `DESCRIPTION`, `CREATEDBY`, `AD_ORG_ID`, `A_DEPRECIATION_METHOD_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1683 | `silver_ADEMPIERE.A_DEPRECIATION_METHOD`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_DEPRECIATION_METHOD_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2528 | `silver_ADEMPIERE.A_DEPRECIATION_METHOD` has one row per `A_DEPRECIATION_METHOD_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_DEPRECIATION_METHOD_ID; rows deleted in the source (tombstones).
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_DEPRECIATION_METHOD` — [model page](../../target/silver/tables/adempiere__a_depreciation_method.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_depreciation_method-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
