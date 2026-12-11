---
title: "TR-280 ADEMPIERE__A_ASSET_TRANSFER"
order: 679
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.5757b9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-280 ADEMPIERE__A_ASSET_TRANSFER

|  |  |
|---|---|
| ID | TR-280 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_TRANSFER` (from [ADEMPIERE.A_ASSET_TRANSFER](../../source/tables/adempiere.a_asset_transfer.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_TRANSFER` — [model page](../../target/silver/tables/adempiere__a_asset_transfer.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_TRANSFER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_TRANSFER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_TRANSFER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `A_TRANSFER_BALANCE_IS` = computed as `CASE "A_TRANSFER_BALANCE_IS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `A_TRANSFER_BALANCE` = computed as `CASE "A_TRANSFER_BALANCE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `POSTED` = computed as `CASE "POSTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
16. (result) Pass through `A_ASSET_ACCT_ID`, `A_ASSET_TRANSFER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMDEPRECIATION_ACCT`, `A_ASSET_ACCT_NEW`, `A_DEPRECIATION_ACCT`, `A_DEPRECIATION_ACCT_STR`, `A_DISPOSAL_LOSS_NEW`, `A_SPLIT_PERCENT`, `A_PERIOD_START`, `A_PERIOD_END` and 34 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-204 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_CAPVSEXP`: accepted_values ['Cap', 'Exp'] (from application code). | accepted_values ['Cap', 'Exp']: not run |
| BR-205 | `ADEMPIERE__A_ASSET_TRANSFER`.`DOCACTION`: accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] (from application code). | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL']: not run |
| BR-206 | `ADEMPIERE__A_ASSET_TRANSFER`.`DOCSTATUS`: accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] (from application code). | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP']: not run |
| BR-207 | `ADEMPIERE__A_ASSET_TRANSFER`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1133 | `silver_ADEMPIERE.A_ASSET_TRANSFER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMDEPRECIATION_NEW_ACCT`, `A_ASSET_ID`, `A_ASSET_NEW_ACCT`, `A_ASSET_TRANSFER_ID`, `A_CAPVSEXP`, `A_DEPRECIATION_NEW_ACCT`, `A_DISPOSAL_LOSS_NEW_ACCT`, `A_DISPOSAL_REVENUE_NEW_ACCT`, `A_PERIOD_END`, `A_PERIOD_START`, `A_SPLIT_PERCENT`, `A_TRANSFER_BALANCE`, `A_TRANSFER_BALANCE_IS`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `DATEACCT`, `DOCACTION`, `DOCSTATUS`, `ISACTIVE`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (27 columns): not run 27 |
| CON-1978 | `silver_ADEMPIERE.A_ASSET_TRANSFER` has one row per `A_ASSET_TRANSFER_ID`. | unique: not run |
| CON-3547 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_ACCUMDEPRECIATION_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3548 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_ACCUMDEPRECIATION_NEW_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3549 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_ASSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3550 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3551 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_ASSET_NEW_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3552 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_DEPRECIATION_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3553 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_DEPRECIATION_NEW_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3554 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_DISPOSAL_LOSS_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3555 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_DISPOSAL_LOSS_NEW_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3556 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_DISPOSAL_REVENUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3557 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_DISPOSAL_REVENUE_NEW_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3558 | `ADEMPIERE__A_ASSET_TRANSFER`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3559 | `ADEMPIERE__A_ASSET_TRANSFER`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_TRANSFER_ID; rows deleted in the source (tombstones).
- 41 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_TRANSFER` — [model page](../../target/silver/tables/adempiere__a_asset_transfer.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_transfer-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
