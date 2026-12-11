---
title: "TR-260 ADEMPIERE__A_ASSET_CHANGE"
order: 659
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.78854a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-260 ADEMPIERE__A_ASSET_CHANGE

|  |  |
|---|---|
| ID | TR-260 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_CHANGE` (from [ADEMPIERE.A_ASSET_CHANGE](../../source/tables/adempiere.a_asset_change.md)) |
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
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISINPOSESSION` = computed as `CASE "ISINPOSESSION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISFULLYDEPRECIATED` = computed as `CASE "ISFULLYDEPRECIATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISDISPOSED` = computed as `CASE "ISDISPOSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `ISDEPRECIATED` = computed as `CASE "ISDEPRECIATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `ISOWNED` = computed as `CASE "ISOWNED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
16. (result) Pass through `A_ASSET_CHANGE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `A_ASSET_ID`, `CHANGETYPE`, `CHANGEDATE`, `CHANGEAMT`, `USELIFEYEARS` and 61 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-175 | `ADEMPIERE__A_ASSET_CHANGE`.`A_DEPRECIATION_MANUAL_PERIOD`: accepted_values ['PR', 'YR'] (from application code). | accepted_values ['PR', 'YR']: not run |
| BR-176 | `ADEMPIERE__A_ASSET_CHANGE`.`A_REVAL_CAL_METHOD`: accepted_values ['DFT', 'IDF', 'YBF'] (from application code). | accepted_values ['DFT', 'IDF', 'YBF']: not run |
| BR-177 | `ADEMPIERE__A_ASSET_CHANGE`.`CHANGETYPE`: accepted_values ['ADD', 'BAL', 'CRT', 'DEP', 'DIS', 'EXP', 'FOR', 'IMP', 'RVL', 'SET', 'SPL', 'TRN', 'UPD', 'USE'] (from application code). | accepted_values ['ADD', 'BAL', 'CRT', 'DEP', 'DIS', 'EXP', 'FOR', 'IMP', 'RVL', 'SET', 'SPL', 'TRN', 'UPD', 'USE']: not run |
| BR-178 | `ADEMPIERE__A_ASSET_CHANGE`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1113 | `silver_ADEMPIERE.A_ASSET_CHANGE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASSETVALUEAMT`, `A_ASSET_CHANGE_ID`, `A_ASSET_ID`, `CHANGETYPE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `TEXTDETAILS`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-1958 | `silver_ADEMPIERE.A_ASSET_CHANGE` has one row per `A_ASSET_CHANGE_ID`. | unique: not run |
| CON-3474 | `ADEMPIERE__A_ASSET_CHANGE`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-3475 | `ADEMPIERE__A_ASSET_CHANGE`.`A_ACCUMDEPRECIATION_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3476 | `ADEMPIERE__A_ASSET_CHANGE`.`A_ASSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3477 | `ADEMPIERE__A_ASSET_CHANGE`.`A_ASSET_ADDITION_ID` references ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID". | relationships → ADEMPIERE__A_ASSET_ADDITION."A_ASSET_ADDITION_ID": not run |
| CON-3478 | `ADEMPIERE__A_ASSET_CHANGE`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3479 | `ADEMPIERE__A_ASSET_CHANGE`.`A_ASSET_RETIREMENT_ID` references ADEMPIERE__A_ASSET_RETIREMENT."A_ASSET_RETIREMENT_ID". | relationships → ADEMPIERE__A_ASSET_RETIREMENT."A_ASSET_RETIREMENT_ID": not run |
| CON-3480 | `ADEMPIERE__A_ASSET_CHANGE`.`A_DEPRECIATION_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3481 | `ADEMPIERE__A_ASSET_CHANGE`.`A_DEPRECIATION_TABLE_HEADER_ID` references ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID". | relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID": not run |
| CON-3482 | `ADEMPIERE__A_ASSET_CHANGE`.`A_DISPOSAL_LOSS_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3483 | `ADEMPIERE__A_ASSET_CHANGE`.`A_DISPOSAL_REVENUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3484 | `ADEMPIERE__A_ASSET_CHANGE`.`A_PARENT_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3485 | `ADEMPIERE__A_ASSET_CHANGE`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3486 | `ADEMPIERE__A_ASSET_CHANGE`.`C_BPARTNER_ID` references ADEMPIERE__C_BPARTNER."C_BPARTNER_ID". | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID": not run |
| CON-3487 | `ADEMPIERE__A_ASSET_CHANGE`.`C_BPARTNER_LOCATION_ID` references ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID". | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID": not run |
| CON-3488 | `ADEMPIERE__A_ASSET_CHANGE`.`C_LOCATION_ID` references ADEMPIERE__C_LOCATION."C_LOCATION_ID". | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID": not run |
| CON-3489 | `ADEMPIERE__A_ASSET_CHANGE`.`C_VALIDCOMBINATION_ID` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_CHANGE_ID; rows deleted in the source (tombstones).
- 29 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 4 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_CHANGE` — [model page](../../target/silver/tables/adempiere__a_asset_change.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_change-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
