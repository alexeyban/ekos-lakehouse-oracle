---
title: "TR-291 ADEMPIERE__A_DEPRECIATION_TABLE_HEADER"
order: 690
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.4176da
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-291 ADEMPIERE__A_DEPRECIATION_TABLE_HEADER

|  |  |
|---|---|
| ID | TR-291 |
| Input | `bronze_idem_ADEMPIERE.A_DEPRECIATION_TABLE_HEADER` (from [ADEMPIERE.A_DEPRECIATION_TABLE_HEADER](../../source/tables/adempiere.a_depreciation_table_header.md)) |
| Output | `silver_ADEMPIERE.A_DEPRECIATION_TABLE_HEADER` — [model page](../../target/silver/tables/adempiere__a_depreciation_table_header.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_DEPRECIATION_TABLE_HEADER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_DEPRECIATION_TABLE_HEADER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_DEPRECIATION_TABLE_HEADER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `A_DEPRECIATION_TABLE_HEADER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_TERM`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `CREATED`, `A_TABLE_RATE_TYPE`, `A_DEPRECIATION_TABLE_CODE`, `A_DEPRECIATION_TABLE_HEADER_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-220 | `ADEMPIERE__A_DEPRECIATION_TABLE_HEADER`.`A_TABLE_RATE_TYPE`: accepted_values ['AM', 'RT'] (from application code). | accepted_values ['AM', 'RT']: not run |
| BR-221 | `ADEMPIERE__A_DEPRECIATION_TABLE_HEADER`.`A_TERM`: accepted_values ['PR', 'YR'] (from application code). | accepted_values ['PR', 'YR']: not run |
| CON-1144 | `silver_ADEMPIERE.A_DEPRECIATION_TABLE_HEADER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_DEPRECIATION_TABLE_CODE`, `A_DEPRECIATION_TABLE_HEADER_ID`, `A_TABLE_RATE_TYPE`, `A_TERM`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `ISACTIVE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-1989 | `silver_ADEMPIERE.A_DEPRECIATION_TABLE_HEADER` has one row per `A_DEPRECIATION_TABLE_HEADER_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_DEPRECIATION_TABLE_HEADER_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_DEPRECIATION_TABLE_HEADER` — [model page](../../target/silver/tables/adempiere__a_depreciation_table_header.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_depreciation_table_header-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
