---
title: "TR-258 ADEMPIERE__A_ASSET_ACCT"
order: 657
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.66be9b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-258 ADEMPIERE__A_ASSET_ACCT

|  |  |
|---|---|
| ID | TR-258 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_ACCT` (from [ADEMPIERE.A_ASSET_ACCT](../../source/tables/adempiere.a_asset_acct.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_ACCT` — [model page](../../target/silver/tables/adempiere__a_asset_acct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_ACCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_ACCT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_ACCT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `A_ASSET_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `A_DEPRECIATION_ID`, `A_DEPRECIATION_ACCT`, `A_ACCUMDEPRECIATION_ACCT`, `A_DISPOSAL_LOSS` and 36 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-167 | `ADEMPIERE__A_ASSET_ACCT`.`A_DEPRECIATION_MANUAL_PERIOD`: accepted_values ['PR', 'YR'] (from application code). | accepted_values ['PR', 'YR']: not run |
| BR-168 | `ADEMPIERE__A_ASSET_ACCT`.`A_REVAL_CAL_METHOD`: accepted_values ['DFT', 'IDF', 'YBF'] (from application code). | accepted_values ['DFT', 'IDF', 'YBF']: not run |
| BR-169 | `ADEMPIERE__A_ASSET_ACCT`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1111 | `silver_ADEMPIERE.A_ASSET_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMDEPRECIATION_ACCT`, `A_ASSET_ACCT`, `A_ASSET_ACCT_ID`, `A_ASSET_ID`, `A_DEPRECIATION_ACCT`, `A_DEPRECIATION_F_ID`, `A_DEPRECIATION_ID`, `A_DISPOSAL_LOSS_ACCT`, `A_DISPOSAL_REVENUE_ACCT`, `A_PERIOD_END`, `A_PERIOD_START`, `A_SPLIT_PERCENT`, `CREATED`, `CREATEDBY`, `C_ACCTSCHEMA_ID`, `ISACTIVE`, `POSTINGTYPE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (21 columns): not run 21 |
| CON-1956 | `silver_ADEMPIERE.A_ASSET_ACCT` has one row per `A_ASSET_ACCT_ID`. | unique: not run |
| CON-3439 | `ADEMPIERE__A_ASSET_ACCT`.`A_ACCUMDEPRECIATION_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3440 | `ADEMPIERE__A_ASSET_ACCT`.`A_ASSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3441 | `ADEMPIERE__A_ASSET_ACCT`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-3442 | `ADEMPIERE__A_ASSET_ACCT`.`A_ASSET_SPREAD_ID` references ADEMPIERE__A_ASSET_SPREAD."A_ASSET_SPREAD_ID". | relationships → ADEMPIERE__A_ASSET_SPREAD."A_ASSET_SPREAD_ID": not run |
| CON-3443 | `ADEMPIERE__A_ASSET_ACCT`.`A_DEPRECIATION_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3444 | `ADEMPIERE__A_ASSET_ACCT`.`A_DEPRECIATION_CONV_F_ID` references ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID". | relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID": not run |
| CON-3445 | `ADEMPIERE__A_ASSET_ACCT`.`A_DEPRECIATION_CONV_ID` references ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID". | relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID": not run |
| CON-3446 | `ADEMPIERE__A_ASSET_ACCT`.`A_DEPRECIATION_F_ID` references ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID". | relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID": not run |
| CON-3447 | `ADEMPIERE__A_ASSET_ACCT`.`A_DEPRECIATION_ID` references ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID". | relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID": not run |
| CON-3448 | `ADEMPIERE__A_ASSET_ACCT`.`A_DEPRECIATION_METHOD_F_ID` references ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID". | relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID": not run |
| CON-3449 | `ADEMPIERE__A_ASSET_ACCT`.`A_DEPRECIATION_METHOD_ID` references ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID". | relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID": not run |
| CON-3450 | `ADEMPIERE__A_ASSET_ACCT`.`A_DEPRECIATION_TABLE_HEADER_ID` references ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID". | relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID": not run |
| CON-3451 | `ADEMPIERE__A_ASSET_ACCT`.`A_DISPOSAL_GAIN_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3452 | `ADEMPIERE__A_ASSET_ACCT`.`A_DISPOSAL_LOSS_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3453 | `ADEMPIERE__A_ASSET_ACCT`.`A_DISPOSAL_REVENUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3454 | `ADEMPIERE__A_ASSET_ACCT`.`A_REVAL_ADEP_OFFSET_CUR_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3455 | `ADEMPIERE__A_ASSET_ACCT`.`A_REVAL_ADEP_OFFSET_PRIOR_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3456 | `ADEMPIERE__A_ASSET_ACCT`.`A_REVAL_COST_OFFSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3457 | `ADEMPIERE__A_ASSET_ACCT`.`A_REVAL_COST_OFFSET_PRIOR_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3458 | `ADEMPIERE__A_ASSET_ACCT`.`A_REVAL_DEPEXP_OFFSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3459 | `ADEMPIERE__A_ASSET_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_ACCT_ID; rows deleted in the source (tombstones).
- 43 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_ACCT` — [model page](../../target/silver/tables/adempiere__a_asset_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
