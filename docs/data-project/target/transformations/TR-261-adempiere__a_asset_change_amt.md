---
title: "TR-261 ADEMPIERE__A_ASSET_CHANGE_AMT"
order: 660
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6a0c1b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-261 ADEMPIERE__A_ASSET_CHANGE_AMT

How `silver_ADEMPIERE.A_ASSET_CHANGE_AMT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-261 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_CHANGE_AMT` (from [ADEMPIERE.A_ASSET_CHANGE_AMT](../../source/data-model/a/a_asset_change_amt.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_CHANGE_AMT` — [model page](../../target/silver/tables/adempiere__a_asset_change_amt.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_CHANGE_AMT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_CHANGE_ID`, `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_CHANGE_ID`, `C_ACCTSCHEMA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_CHANGE_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `ASSETVALUEAMT`, `ASSETMARKETVALUEAMT`, `ASSETBOOKVALUEAMT`, `ASSETACCUMDEPRECIATIONAMT`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1655 | `silver_ADEMPIERE.A_ASSET_CHANGE_AMT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASSETACCUMDEPRECIATIONAMT`, `ASSETBOOKVALUEAMT`, `ASSETMARKETVALUEAMT`, `ASSETVALUEAMT`, `A_ASSET_CHANGE_ID`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2500 | `silver_ADEMPIERE.A_ASSET_CHANGE_AMT` has one row per `A_ASSET_CHANGE_ID`, `C_ACCTSCHEMA_ID`. | unique combination (A_ASSET_CHANGE_ID, C_ACCTSCHEMA_ID): not run |
| CON-4031 | `ADEMPIERE__A_ASSET_CHANGE_AMT`.`A_ASSET_CHANGE_ID` references ADEMPIERE__A_ASSET_CHANGE."A_ASSET_CHANGE_ID". | relationships → ADEMPIERE__A_ASSET_CHANGE."A_ASSET_CHANGE_ID": not run |
| CON-4032 | `ADEMPIERE__A_ASSET_CHANGE_AMT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_CHANGE_ID, C_ACCTSCHEMA_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_ASSET_CHANGE_AMT` — [model page](../../target/silver/tables/adempiere__a_asset_change_amt.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_change_amt-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
