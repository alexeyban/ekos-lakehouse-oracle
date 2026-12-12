---
title: "TR-260 ADEMPIERE__A_ASSET_CHANGE"
order: 659
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.8aaab3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-260 ADEMPIERE__A_ASSET_CHANGE

How `silver_ADEMPIERE.A_ASSET_CHANGE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-260 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_CHANGE` (from [ADEMPIERE.A_ASSET_CHANGE](../../source/data-model/a/a_asset_change.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_CHANGE` — [model page](../../target/silver/tables/adempiere__a_asset_change.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_CHANGE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_CHANGE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_CHANGE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 6 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISINPOSESSION`, `ISFULLYDEPRECIATED`, `ISDISPOSED`, `ISDEPRECIATED`, `ISOWNED`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_CHANGE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `A_ASSET_ID`, `CHANGETYPE`, `CHANGEDATE`, `CHANGEAMT`, `USELIFEYEARS` and 61 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1654 | `silver_ADEMPIERE.A_ASSET_CHANGE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASSETVALUEAMT`, `A_ASSET_CHANGE_ID`, `A_ASSET_ID`, `CHANGETYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `TEXTDETAILS`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-175 | `ADEMPIERE__A_ASSET_CHANGE`.`A_DEPRECIATION_MANUAL_PERIOD`: accepted values `PR` Period, `YR` Yearly (from application code). | accepted values `PR` Period, `YR` Yearly: not run |
| CON-176 | `ADEMPIERE__A_ASSET_CHANGE`.`A_REVAL_CAL_METHOD`: accepted values `DFT` Default, `IDF` Inception to date, `YBF` Year Balances (from application code). | accepted values `DFT` Default, `IDF` Inception to date, `YBF` Year Balances: not run |
| CON-177 | `ADEMPIERE__A_ASSET_CHANGE`.`CHANGETYPE`: accepted values `ADD` Addition, `BAL` Balance, `CRT` Create, `DEP` Depreciation, `DIS` Disposal, `EXP` Expense, `FOR` Forecast, `IMP` Import, `RVL` Revaluation, `SET` Setup, `SPL` Split, `TRN` Transfer, `UPD` Update, `USE` Usage (from application code). | accepted values `ADD` Addition, `BAL` Balance, `CRT` Create, `DEP` Depreciation, `DIS` Disposal, `EXP` Expense, `FOR` Forecast, `IMP` Import, `RVL` Revaluation, `SET` Setup, `SPL` Split, `TRN` Transfer, `UPD` Update, `USE` Usage: not run |
| CON-178 | `ADEMPIERE__A_ASSET_CHANGE`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-2499 | `silver_ADEMPIERE.A_ASSET_CHANGE` has one row per `A_ASSET_CHANGE_ID`. | unique: not run |

- **16 foreign key rules** of one kind, like `ADEMPIERE__A_ASSET_CHANGE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID" on `AD_USER_ID`, `A_ACCUMDEPRECIATION_ACCT`, `A_ASSET_ACCT`, `A_ASSET_ADDITION_ID`, `A_ASSET_ID`, `A_ASSET_RETIREMENT_ID`, `A_DEPRECIATION_ACCT`, `A_DEPRECIATION_TABLE_HEADER_ID`, `A_DISPOSAL_LOSS_ACCT`, `A_DISPOSAL_REVENUE_ACCT`, `A_PARENT_ASSET_ID`, `C_ACCTSCHEMA_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_LOCATION_ID`, `C_VALIDCOMBINATION_ID` (CON-4015 to CON-4030; tests: not run 16).

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_CHANGE_ID; rows deleted in the source (tombstones).
- 29 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_CHANGE` — [model page](../../target/silver/tables/adempiere__a_asset_change.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_change-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
