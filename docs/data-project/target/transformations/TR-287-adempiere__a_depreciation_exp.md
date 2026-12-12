---
title: "TR-287 ADEMPIERE__A_DEPRECIATION_EXP"
order: 686
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.32253e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-287 ADEMPIERE__A_DEPRECIATION_EXP

How `silver_ADEMPIERE.A_DEPRECIATION_EXP` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-287 |
| Input | `bronze_idem_ADEMPIERE.A_DEPRECIATION_EXP` (from [ADEMPIERE.A_DEPRECIATION_EXP](../../source/data-model/a/a_depreciation_exp.md)) |
| Output | `silver_ADEMPIERE.A_DEPRECIATION_EXP` — [model page](../../target/silver/tables/adempiere__a_depreciation_exp.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_DEPRECIATION_EXP`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISDEPRECIATED` = computed as `CASE "ISDEPRECIATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `A_DEPRECIATION_EXP_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ENTRY_TYPE`, `CREATED`, `DATEACCT`, `EXPENSE`, `UPDATEDBY`, `UPDATED`, `POSTINGTYPE`, `DESCRIPTION`, `CREATEDBY` and 22 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1681 | `silver_ADEMPIERE.A_DEPRECIATION_EXP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMULATED_DEPR_DELTA`, `A_ACCUMULATED_DEPR_F_DELTA`, `A_ASSET_COST_DELTA`, `A_ASSET_ID`, `A_DEPRECIATION_EXP_ID`, `A_ENTRY_TYPE`, `A_PERIOD`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `EXPENSE`, `EXPENSE_F`, `ISACTIVE`, `ISDEPRECIATED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-216 | `ADEMPIERE__A_DEPRECIATION_EXP`.`A_ENTRY_TYPE`: accepted values `DEP` Depreciation, `DIS` Disposals, `FOR` Forecasts, `NEW` New, `SPL` Splits, `TRN` Transfers (from application code). | accepted values `DEP` Depreciation, `DIS` Disposals, `FOR` Forecasts, `NEW` New, `SPL` Splits, `TRN` Transfers: not run |
| CON-217 | `ADEMPIERE__A_DEPRECIATION_EXP`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-2526 | `silver_ADEMPIERE.A_DEPRECIATION_EXP` has one row per `A_DEPRECIATION_EXP_ID`. | unique: not run |

- **8 foreign key rules** of one kind, like `ADEMPIERE__A_DEPRECIATION_EXP`.`A_ACCOUNT_NUMBER_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" on `A_ACCOUNT_NUMBER_ACCT`, `A_ASSET_ADDITION_ID`, `A_ASSET_DISPOSED_ID`, `A_ASSET_ID`, `A_DEPRECIATION_ENTRY_ID`, `CR_ACCOUNT_ID`, `C_ACCTSCHEMA_ID`, `DR_ACCOUNT_ID` (CON-4110 to CON-4117; tests: not run 8).

## Error handling

- No row is dropped by a filter.
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_DEPRECIATION_EXP` — [model page](../../target/silver/tables/adempiere__a_depreciation_exp.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_depreciation_exp-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
