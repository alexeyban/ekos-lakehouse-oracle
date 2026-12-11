---
title: "TR-266 ADEMPIERE__A_ASSET_GROUP_ACCT"
order: 665
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.be7c79
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-266 ADEMPIERE__A_ASSET_GROUP_ACCT

|  |  |
|---|---|
| ID | TR-266 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_GROUP_ACCT` (from [ADEMPIERE.A_ASSET_GROUP_ACCT](../../source/tables/adempiere.a_asset_group_acct.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_GROUP_ACCT` — [model page](../../target/silver/tables/adempiere__a_asset_group_acct.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_GROUP_ACCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_GROUP_ACCT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_GROUP_ACCT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `A_ASSET_GROUP_ID`, `C_ACCTSCHEMA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `A_ASSET_ACCT`, `A_DEPRECIATION_ACCT`, `A_ACCUMDEPRECIATION_ACCT`, `A_DISPOSAL_LOSS` and 39 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-186 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DEPRECIATION_MANUAL_PERIOD`: accepted_values ['PR', 'YR'] (from application code). | accepted_values ['PR', 'YR']: not run |
| BR-187 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_REVAL_CAL_METHOD`: accepted_values ['DFT', 'IDF', 'YBF'] (from application code). | accepted_values ['DFT', 'IDF', 'YBF']: not run |
| BR-188 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1119 | `silver_ADEMPIERE.A_ASSET_GROUP_ACCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMDEPRECIATION_ACCT`, `A_ASSET_ACCT`, `A_ASSET_GROUP_ACCT_ID`, `A_ASSET_GROUP_ID`, `A_DEPRECIATION_ACCT`, `A_DEPRECIATION_F_ID`, `A_DEPRECIATION_ID`, `A_SPLIT_PERCENT`, `CREATED`, `C_ACCTSCHEMA_ID`, `POSTINGTYPE`, `UPDATED`, `USELIFEMONTHS_F`, `USELIFEYEARS_F` never NULL. | not_null (16 columns): not run 16 |
| CON-1964 | `silver_ADEMPIERE.A_ASSET_GROUP_ACCT` has one row per `A_ASSET_GROUP_ACCT_ID`. | unique: not run |
| CON-3504 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_ACCUMDEPRECIATION_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3505 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_ASSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3506 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_ASSET_GROUP_ID` references ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID". | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID": not run |
| CON-3507 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DEPRECIATION_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3508 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DEPRECIATION_CONV_F_ID` references ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID". | relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID": not run |
| CON-3509 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DEPRECIATION_CONV_ID` references ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID". | relationships → ADEMPIERE__A_DEPRECIATION_CONVENTION."A_DEPRECIATION_CONVENTION_ID": not run |
| CON-3510 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DEPRECIATION_F_ID` references ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID". | relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID": not run |
| CON-3511 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DEPRECIATION_ID` references ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID". | relationships → ADEMPIERE__A_DEPRECIATION."A_DEPRECIATION_ID": not run |
| CON-3512 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DEPRECIATION_METHOD_F_ID` references ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID". | relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID": not run |
| CON-3513 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DEPRECIATION_METHOD_ID` references ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID". | relationships → ADEMPIERE__A_DEPRECIATION_METHOD."A_DEPRECIATION_METHOD_ID": not run |
| CON-3514 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DEPRECIATION_TABLE_HEADER_ID` references ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID". | relationships → ADEMPIERE__A_DEPRECIATION_TABLE_HEADER."A_DEPRECIATION_TABLE_HEADER_ID": not run |
| CON-3515 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DISPOSAL_GAIN_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3516 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DISPOSAL_LOSS_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3517 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_DISPOSAL_REVENUE_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3518 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_REVAL_ADEP_OFFSET_CUR_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3519 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_REVAL_ADEP_OFFSET_PRIOR_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3520 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_REVAL_COST_OFFSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3521 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_REVAL_COST_OFFSET_PRIOR_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3522 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`A_REVAL_DEPEXP_OFFSET_ACCT` references ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID". | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID": not run |
| CON-3523 | `ADEMPIERE__A_ASSET_GROUP_ACCT`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_GROUP_ACCT_ID; rows deleted in the source (tombstones).
- 37 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_GROUP_ACCT` — [model page](../../target/silver/tables/adempiere__a_asset_group_acct.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_group_acct-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
