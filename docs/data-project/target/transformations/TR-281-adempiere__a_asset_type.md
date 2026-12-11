---
title: "TR-281 ADEMPIERE__A_ASSET_TYPE"
order: 680
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a3101a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-281 ADEMPIERE__A_ASSET_TYPE

|  |  |
|---|---|
| ID | TR-281 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_TYPE` (from [ADEMPIERE.A_ASSET_TYPE](../../source/tables/adempiere.a_asset_type.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_TYPE` — [model page](../../target/silver/tables/adempiere__a_asset_type.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_TYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_TYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_TYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_TYPE_ID`, `NAME`, `VALUE`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `ISOWNED`, `ISINPOSESSION` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-208 | `ADEMPIERE__A_ASSET_TYPE`.`ISDEPRECIABLE`: accepted_values ['NX', 'XN', 'XX', 'XY', 'YX'] (from application code). | accepted_values ['NX', 'XN', 'XX', 'XY', 'YX']: not run |
| BR-209 | `ADEMPIERE__A_ASSET_TYPE`.`ISINPOSESSION`: accepted_values ['NX', 'XN', 'XX', 'XY', 'YX'] (from application code). | accepted_values ['NX', 'XN', 'XX', 'XY', 'YX']: not run |
| BR-210 | `ADEMPIERE__A_ASSET_TYPE`.`ISOWNED`: accepted_values ['NX', 'XN', 'XX', 'XY', 'YX'] (from application code). | accepted_values ['NX', 'XN', 'XX', 'XY', 'YX']: not run |
| CON-1134 | `silver_ADEMPIERE.A_ASSET_TYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_TYPE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEPRECIABLE`, `ISINPOSESSION`, `ISOWNED`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (13 columns): not run 13 |
| CON-1979 | `silver_ADEMPIERE.A_ASSET_TYPE` has one row per `A_ASSET_TYPE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_TYPE_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_TYPE` — [model page](../../target/silver/tables/adempiere__a_asset_type.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_type-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
