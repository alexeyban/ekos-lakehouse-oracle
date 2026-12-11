---
title: "TR-278 ADEMPIERE__A_ASSET_SPLIT"
order: 677
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.59c9e0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-278 ADEMPIERE__A_ASSET_SPLIT

|  |  |
|---|---|
| ID | TR-278 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_SPLIT` (from [ADEMPIERE.A_ASSET_SPLIT](../../source/tables/adempiere.a_asset_split.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_SPLIT` — [model page](../../target/silver/tables/adempiere__a_asset_split.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_SPLIT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_SPLIT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_SPLIT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `A_TRANSFER_BALANCE_IS` = computed as `CASE "A_TRANSFER_BALANCE_IS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `A_ASSET_SPLIT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_AMOUNT_SPLIT`, `A_ASSET_ACCT_ID`, `A_PERCENT_ORIGINAL`, `A_QTY_CURRENT`, `A_SPLIT_TYPE`, `C_PERIOD_ID`, `UPDATEDBY`, `UPDATED`, `POSTINGTYPE` and 10 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-202 | `ADEMPIERE__A_ASSET_SPLIT`.`A_SPLIT_TYPE`: accepted_values ['AMT', 'PER', 'QTY'] (from application code). | accepted_values ['AMT', 'PER', 'QTY']: not run |
| BR-203 | `ADEMPIERE__A_ASSET_SPLIT`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1131 | `silver_ADEMPIERE.A_ASSET_SPLIT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_ACCT_ID`, `A_ASSET_ID`, `A_ASSET_SPLIT_ID`, `A_DEPRECIATION_WORKFILE_ID`, `A_QTY_CURRENT`, `A_SPLIT_TYPE`, `A_TRANSFER_BALANCE_IS`, `CREATED`, `CREATEDBY`, `C_PERIOD_ID`, `DATEACCT`, `ISACTIVE`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-1976 | `silver_ADEMPIERE.A_ASSET_SPLIT` has one row per `A_ASSET_SPLIT_ID`. | unique: not run |
| CON-3545 | `ADEMPIERE__A_ASSET_SPLIT`.`A_ASSET_ID_TO` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3546 | `ADEMPIERE__A_ASSET_SPLIT`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_SPLIT_ID; rows deleted in the source (tombstones).
- 22 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_SPLIT` — [model page](../../target/silver/tables/adempiere__a_asset_split.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_split-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
