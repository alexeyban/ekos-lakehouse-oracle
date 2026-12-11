---
title: "TR-287 ADEMPIERE__A_DEPRECIATION_EXP"
order: 686
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.8b26e8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-287 ADEMPIERE__A_DEPRECIATION_EXP

|  |  |
|---|---|
| ID | TR-287 |
| Input | `bronze_idem_ADEMPIERE.A_DEPRECIATION_EXP` (from [ADEMPIERE.A_DEPRECIATION_EXP](../../source/tables/adempiere.a_depreciation_exp.md)) |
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
| BR-216 | `ADEMPIERE__A_DEPRECIATION_EXP`.`A_ENTRY_TYPE`: accepted_values ['DEP', 'DIS', 'FOR', 'NEW', 'SPL', 'TRN'] (from application code). | accepted_values ['DEP', 'DIS', 'FOR', 'NEW', 'SPL', 'TRN']: not run |
| BR-217 | `ADEMPIERE__A_DEPRECIATION_EXP`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1140 | `silver_ADEMPIERE.A_DEPRECIATION_EXP`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMULATED_DEPR_DELTA`, `A_ACCUMULATED_DEPR_F_DELTA`, `A_ASSET_COST_DELTA`, `A_ASSET_ID`, `A_DEPRECIATION_EXP_ID`, `A_ENTRY_TYPE`, `A_PERIOD`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `EXPENSE`, `EXPENSE_F`, `ISACTIVE`, `ISDEPRECIATED`, `PROCESSED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-1985 | `silver_ADEMPIERE.A_DEPRECIATION_EXP` has one row per `A_DEPRECIATION_EXP_ID`. | unique: not run |
| CON-3569 | `ADEMPIERE__A_DEPRECIATION_EXP`.`A_ACCOUNT_NUMBER_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3570 | `ADEMPIERE__A_DEPRECIATION_EXP`.`A_ASSET_ADDITION_ID` references ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID". | relationships → ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID": not run |
| CON-3571 | `ADEMPIERE__A_DEPRECIATION_EXP`.`A_ASSET_DISPOSED_ID` references ADEMPIERE__A_ASSET_DISPOSED."A_ASSET_DISPOSED_ID". | relationships → ADEMPIERE__A_ASSET_DISPOSED."A_ASSET_DISPOSED_ID": not run |
| CON-3572 | `ADEMPIERE__A_DEPRECIATION_EXP`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3573 | `ADEMPIERE__A_DEPRECIATION_EXP`.`A_DEPRECIATION_ENTRY_ID` references ADEMPIERE__A_DEPRECIATION_ENTRY."A_DEPRECIATION_ENTRY_ID". | relationships → ADEMPIERE__A_DEPRECIATION_ENTRY."A_DEPRECIATION_ENTRY_ID": not run |
| CON-3574 | `ADEMPIERE__A_DEPRECIATION_EXP`.`CR_ACCOUNT_ID` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3575 | `ADEMPIERE__A_DEPRECIATION_EXP`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3576 | `ADEMPIERE__A_DEPRECIATION_EXP`.`DR_ACCOUNT_ID` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- No row is dropped by a filter.
- 28 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_DEPRECIATION_EXP` — [model page](../../target/silver/tables/adempiere__a_depreciation_exp.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_depreciation_exp-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
