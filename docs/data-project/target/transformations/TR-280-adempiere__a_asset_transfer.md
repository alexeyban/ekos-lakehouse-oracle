---
title: "TR-280 ADEMPIERE__A_ASSET_TRANSFER"
order: 679
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.22b496
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-280 ADEMPIERE__A_ASSET_TRANSFER

How `silver_ADEMPIERE.A_ASSET_TRANSFER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-280 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_TRANSFER` (from [ADEMPIERE.A_ASSET_TRANSFER](../../source/data-model/a/a_asset_transfer.md)) |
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
9. 6 Y/N flags become booleans (`Y` true, `N` false): `A_TRANSFER_BALANCE_IS`, `A_TRANSFER_BALANCE`, `PROCESSING`, `PROCESSED`, `ISACTIVE`, `POSTED`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_ACCT_ID`, `A_ASSET_TRANSFER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMDEPRECIATION_ACCT`, `A_ASSET_ACCT_NEW`, `A_DEPRECIATION_ACCT`, `A_DEPRECIATION_ACCT_STR`, `A_DISPOSAL_LOSS_NEW`, `A_SPLIT_PERCENT`, `A_PERIOD_START`, `A_PERIOD_END` and 34 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1674 | `silver_ADEMPIERE.A_ASSET_TRANSFER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMDEPRECIATION_NEW_ACCT`, `A_ASSET_ID`, `A_ASSET_NEW_ACCT`, `A_ASSET_TRANSFER_ID`, `A_CAPVSEXP`, `A_DEPRECIATION_NEW_ACCT`, `A_DISPOSAL_LOSS_NEW_ACCT`, `A_DISPOSAL_REVENUE_NEW_ACCT`, `A_PERIOD_END`, `A_PERIOD_START`, `A_SPLIT_PERCENT`, `A_TRANSFER_BALANCE`, `A_TRANSFER_BALANCE_IS`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `DATEACCT`, `DOCACTION`, `DOCSTATUS`, `ISACTIVE`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (27 columns): not run 27 |
| CON-204 | `ADEMPIERE__A_ASSET_TRANSFER`.`A_CAPVSEXP`: accepted values `Cap` Capital, `Exp` Expense (from application code). | accepted values `Cap` Capital, `Exp` Expense: not run |
| CON-205 | `ADEMPIERE__A_ASSET_TRANSFER`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-206 | `ADEMPIERE__A_ASSET_TRANSFER`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-207 | `ADEMPIERE__A_ASSET_TRANSFER`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-2519 | `silver_ADEMPIERE.A_ASSET_TRANSFER` has one row per `A_ASSET_TRANSFER_ID`. | unique: not run |

- **13 foreign key rules** of one kind, like `ADEMPIERE__A_ASSET_TRANSFER`.`A_ACCUMDEPRECIATION_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" on `A_ACCUMDEPRECIATION_ACCT`, `A_ACCUMDEPRECIATION_NEW_ACCT`, `A_ASSET_ACCT`, `A_ASSET_ID`, `A_ASSET_NEW_ACCT`, `A_DEPRECIATION_ACCT`, `A_DEPRECIATION_NEW_ACCT`, `A_DISPOSAL_LOSS_ACCT`, `A_DISPOSAL_LOSS_NEW_ACCT`, `A_DISPOSAL_REVENUE_ACCT`, `A_DISPOSAL_REVENUE_NEW_ACCT`, `C_ACCTSCHEMA_ID`, `C_PERIOD_ID` (CON-4088 to CON-4100; tests: not run 13).

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_TRANSFER_ID; rows deleted in the source (tombstones).
- 41 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_TRANSFER` — [model page](../../target/silver/tables/adempiere__a_asset_transfer.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_transfer-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
