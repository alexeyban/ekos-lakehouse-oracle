---
title: "TR-259 ADEMPIERE__A_ASSET_ADDITION"
order: 658
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.792f50
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-259 ADEMPIERE__A_ASSET_ADDITION

How `silver_ADEMPIERE.A_ASSET_ADDITION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-259 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_ADDITION` (from [ADEMPIERE.A_ASSET_ADDITION](../../source/data-model/a/a_asset_addition.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_ADDITION` — [model page](../../target/silver/tables/adempiere__a_asset_addition.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_ADDITION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_ADDITION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_ADDITION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `PROCESSED`, `A_CREATEASSET`, `ISAPPROVED`, `PROCESSING`, `A_ACCUMULATED_DEPR_ADJUST`, `POSTED`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_ADDITION_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `A_ASSET_ID`, `ASSETVALUEAMT`, `C_INVOICELINE_ID`, `A_QTY_CURRENT`, `DESCRIPTION` and 33 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1653 | `silver_ADEMPIERE.A_ASSET_ADDITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASSETAMTENTERED`, `ASSETVALUEAMT`, `A_ACCUMULATED_DEPR`, `A_ACCUMULATED_DEPR_ADJUST`, `A_ACCUMULATED_DEPR_F`, `A_ASSET_ADDITION_ID`, `A_ASSET_ID`, `A_CAPVSEXP`, `A_CREATEASSET`, `A_PERIOD_START`, `A_QTY_CURRENT`, `A_SOURCETYPE`, `CREATED`, `CREATEDBY`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `DATEDOC`, `DELTAUSELIFEYEARS`, `DELTAUSELIFEYEARS_F`, `DOCSTATUS`, `ISACTIVE`, `ISAPPROVED`, `POSTED`, `POSTINGTYPE`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (29 columns): not run 29 |
| CON-170 | `ADEMPIERE__A_ASSET_ADDITION`.`A_CAPVSEXP`: accepted values `Cap` Capital, `Exp` Expense (from application code). | accepted values `Cap` Capital, `Exp` Expense: not run |
| CON-171 | `ADEMPIERE__A_ASSET_ADDITION`.`A_SOURCETYPE`: accepted values `IMP` Imported, `INV` Invoice, `JRN` Journal Entry, `MAN` Manual, `PRJ` Project (from application code). | accepted values `IMP` Imported, `INV` Invoice, `JRN` Journal Entry, `MAN` Manual, `PRJ` Project: not run |
| CON-172 | `ADEMPIERE__A_ASSET_ADDITION`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-173 | `ADEMPIERE__A_ASSET_ADDITION`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-174 | `ADEMPIERE__A_ASSET_ADDITION`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-2498 | `silver_ADEMPIERE.A_ASSET_ADDITION` has one row per `A_ASSET_ADDITION_ID`. | unique: not run |

- **14 foreign key rules** of one kind, like `ADEMPIERE__A_ASSET_ADDITION`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID" on `A_ASSET_ID`, `C_CHARGE_ID`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `C_DOCTYPE_ID`, `C_INVOICELINE_ID`, `C_INVOICE_ID`, `C_PROJECT_ID`, `GL_JOURNALBATCH_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_INOUTLINE_ID`, `M_LOCATOR_ID`, `M_MATCHINV_ID`, `M_PRODUCT_ID` (CON-4001 to CON-4014; tests: not run 14).

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_ADDITION_ID; rows deleted in the source (tombstones).
- 44 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_ADDITION` — [model page](../../target/silver/tables/adempiere__a_asset_addition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_addition-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
