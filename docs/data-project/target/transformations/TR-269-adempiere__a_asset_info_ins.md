---
title: "TR-269 ADEMPIERE__A_ASSET_INFO_INS"
order: 668
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.d29a71
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-269 ADEMPIERE__A_ASSET_INFO_INS

How `silver_ADEMPIERE.A_ASSET_INFO_INS` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-269 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_INFO_INS` (from [ADEMPIERE.A_ASSET_INFO_INS](../../source/data-model/a/a_asset_info_ins.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_INFO_INS` — [model page](../../target/silver/tables/adempiere__a_asset_info_ins.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_INFO_INS`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_INFO_INS_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_INFO_INS_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_INFO_INS_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_INS_VALUE`, `A_POLICY_NO`, `A_REPLACE_COST`, `CREATEDBY`, `TEXT`, `UPDATEDBY`, `UPDATED`, `CREATED`, `A_RENEWAL_DATE` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1663 | `silver_ADEMPIERE.A_ASSET_INFO_INS`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_ID`, `A_ASSET_INFO_INS_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2508 | `silver_ADEMPIERE.A_ASSET_INFO_INS` has one row per `A_ASSET_INFO_INS_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_INFO_INS_ID; rows deleted in the source (tombstones).
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_ASSET_INFO_INS` — [model page](../../target/silver/tables/adempiere__a_asset_info_ins.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_info_ins-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
