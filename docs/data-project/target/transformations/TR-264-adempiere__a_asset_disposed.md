---
title: "TR-264 ADEMPIERE__A_ASSET_DISPOSED"
order: 663
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.776e5d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-264 ADEMPIERE__A_ASSET_DISPOSED

How `silver_ADEMPIERE.A_ASSET_DISPOSED` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-264 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_DISPOSED` (from [ADEMPIERE.A_ASSET_DISPOSED](../../source/data-model/a/a_asset_disposed.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_DISPOSED` — [model page](../../target/silver/tables/adempiere__a_asset_disposed.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_DISPOSED`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_DISPOSED_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_DISPOSED_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 6 Y/N flags become booleans (`Y` true, `N` false): `PROCESSED`, `PROCESSING`, `ISACTIVE`, `ISAPPROVED`, `ISDISPOSED`, `POSTED`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_DISPOSED_ID`, `AD_CLIENT_ID`, `A_ASSET_ID`, `A_DISPOSED_DATE`, `A_DISPOSED_REASON`, `C_PERIOD_ID`, `CREATEDBY`, `DATEDOC`, `UPDATEDBY`, `UPDATED`, `DATEACCT`, `CREATED` and 21 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1658 | `silver_ADEMPIERE.A_ASSET_DISPOSED`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMULATED_DEPR`, `A_ACCUMULATED_DEPR_DELTA`, `A_ACTIVATION_METHOD`, `A_ASSET_DISPOSED_ID`, `A_ASSET_ID`, `A_DISPOSAL_AMT`, `A_DISPOSED_DATE`, `A_DISPOSED_METHOD`, `CREATED`, `CREATEDBY`, `DATEACCT`, `DATEDOC`, `DOCUMENTNO`, `EXPENSE`, `ISACTIVE`, `ISAPPROVED`, `POSTED`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (24 columns): not run 24 |
| CON-179 | `ADEMPIERE__A_ASSET_DISPOSED`.`A_ACTIVATION_METHOD`: accepted values `AA` Activation (from application code). | accepted values `AA` Activation: not run |
| CON-180 | `ADEMPIERE__A_ASSET_DISPOSED`.`A_ASSET_STATUS`: accepted values `AC` Activated, `DI` Disposed, `DP` Depreciated, `NW` New, `PR` Preservation, `RE` Retired, `SO` Sold (from application code). | accepted values `AC` Activated, `DI` Disposed, `DP` Depreciated, `NW` New, `PR` Preservation, `RE` Retired, `SO` Sold: not run |
| CON-181 | `ADEMPIERE__A_ASSET_DISPOSED`.`A_DISPOSED_METHOD`: accepted values `C` Cash, `C_` Cash_, `PD` Partial Retirement, `PR` Preservation, `S` Simple, `S_` Simple_, `T1` Trade, `T2` Trade w/cash (from application code). | accepted values `C` Cash, `C_` Cash_, `PD` Partial Retirement, `PR` Preservation, `S` Simple, `S_` Simple_, `T1` Trade, `T2` Trade w/cash: not run |
| CON-182 | `ADEMPIERE__A_ASSET_DISPOSED`.`A_DISPOSED_REASON`: accepted values `C` Charity, `D` Destroyed, `S` Scraped, `S1` Sold, `S2` Sold w/Trade, `T` Theft (from application code). | accepted values `C` Charity, `D` Destroyed, `S` Scraped, `S1` Sold, `S2` Sold w/Trade, `T` Theft: not run |
| CON-183 | `ADEMPIERE__A_ASSET_DISPOSED`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-184 | `ADEMPIERE__A_ASSET_DISPOSED`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-185 | `ADEMPIERE__A_ASSET_DISPOSED`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-2503 | `silver_ADEMPIERE.A_ASSET_DISPOSED` has one row per `A_ASSET_DISPOSED_ID`. | unique: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__A_ASSET_DISPOSED`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID" on `A_ASSET_ID`, `A_ASSET_TRADE_ID`, `C_DOCTYPE_ID`, `C_INVOICELINE_ID`, `C_INVOICE_ID`, `C_PERIOD_ID` (CON-4037 to CON-4042; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_DISPOSED_ID; rows deleted in the source (tombstones).
- 31 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 7 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_DISPOSED` — [model page](../../target/silver/tables/adempiere__a_asset_disposed.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_disposed-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
