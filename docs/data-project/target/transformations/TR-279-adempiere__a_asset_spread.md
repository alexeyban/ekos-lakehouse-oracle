---
title: "TR-279 ADEMPIERE__A_ASSET_SPREAD"
order: 678
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.427e66
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-279 ADEMPIERE__A_ASSET_SPREAD

How `silver_ADEMPIERE.A_ASSET_SPREAD` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-279 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_SPREAD` (from [ADEMPIERE.A_ASSET_SPREAD](../../source/data-model/a/a_asset_spread.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_SPREAD` — [model page](../../target/silver/tables/adempiere__a_asset_spread.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_SPREAD`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_SPREAD_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_SPREAD_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_SPREAD_ID`, `DESCRIPTION`, `AD_CLIENT_ID`, `A_ASSET_SPREAD_TYPE`, `A_PERIOD_10`, `A_PERIOD_12`, `A_PERIOD_14`, `A_PERIOD_3`, `A_PERIOD_5`, `A_PERIOD_7`, `UPDATEDBY`, `UPDATED` and 12 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1673 | `silver_ADEMPIERE.A_ASSET_SPREAD`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_SPREAD_ID`, `A_PERIOD_1`, `A_PERIOD_10`, `A_PERIOD_11`, `A_PERIOD_12`, `A_PERIOD_13`, `A_PERIOD_14`, `A_PERIOD_2`, `A_PERIOD_3`, `A_PERIOD_4`, `A_PERIOD_5`, `A_PERIOD_6`, `A_PERIOD_7`, `A_PERIOD_8`, `A_PERIOD_9`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (22 columns): not run 22 |
| CON-2518 | `silver_ADEMPIERE.A_ASSET_SPREAD` has one row per `A_ASSET_SPREAD_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_SPREAD_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_ASSET_SPREAD` — [model page](../../target/silver/tables/adempiere__a_asset_spread.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_spread-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
