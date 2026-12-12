---
title: "TR-292 ADEMPIERE__A_DEPRECIATION_WORKFILE"
order: 691
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.763038
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-292 ADEMPIERE__A_DEPRECIATION_WORKFILE

How `silver_ADEMPIERE.A_DEPRECIATION_WORKFILE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-292 |
| Input | `bronze_idem_ADEMPIERE.A_DEPRECIATION_WORKFILE` (from [ADEMPIERE.A_DEPRECIATION_WORKFILE](../../source/data-model/a/a_depreciation_workfile.md)) |
| Output | `silver_ADEMPIERE.A_DEPRECIATION_WORKFILE` — [model page](../../target/silver/tables/adempiere__a_depreciation_workfile.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_DEPRECIATION_WORKFILE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISDEPRECIATED` = computed as `CASE "ISDEPRECIATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `A_DEPRECIATION_WORKFILE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMULATED_DEPR`, `A_ASSET_COST`, `A_ASSET_ID`, `A_ASSET_LIFE_CURRENT_YEAR`, `A_PERIOD_FORECAST`, `A_PRIOR_YEAR_ACCUMULATED_DEPR`, `POSTINGTYPE`, `DATEACCT`, `CREATEDBY` and 29 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1686 | `silver_ADEMPIERE.A_DEPRECIATION_WORKFILE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ACCUMULATED_DEPR`, `A_ACCUMULATED_DEPR_F`, `A_ASSET_COST`, `A_ASSET_ID`, `A_ASSET_LIFE_CURRENT_YEAR`, `A_ASSET_LIFE_YEARS`, `A_ASSET_LIFE_YEARS_F`, `A_CURR_DEP_EXP`, `A_DEPRECIATION_WORKFILE_ID`, `A_LIFE_PERIOD`, `A_LIFE_PERIOD_F`, `A_QTY_CURRENT`, `A_SALVAGE_VALUE`, `A_TIP_FINANTARE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PROCESSED`, `UPDATED`, `UPDATEDBY`, `USELIFEMONTHS`, `USELIFEMONTHS_F`, `USELIFEYEARS`, `USELIFEYEARS_F` never NULL. | not_null (26 columns): not run 26 |
| CON-222 | `ADEMPIERE__A_DEPRECIATION_WORKFILE`.`A_TIP_FINANTARE`: accepted values `C` Cofinantare, `P` Proprie, `T` Terti (from application code). | accepted values `C` Cofinantare, `P` Proprie, `T` Terti: not run |
| CON-223 | `ADEMPIERE__A_DEPRECIATION_WORKFILE`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-2531 | `silver_ADEMPIERE.A_DEPRECIATION_WORKFILE` has one row per `A_DEPRECIATION_WORKFILE_ID`. | unique: not run |
| CON-4120 | `ADEMPIERE__A_DEPRECIATION_WORKFILE`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-4121 | `ADEMPIERE__A_DEPRECIATION_WORKFILE`.`A_FUNDINGMODE_ID` references ADEMPIERE__A_FUNDINGMODE."A_FUNDINGMODE_ID". | relationships → ADEMPIERE__A_FUNDINGMODE."A_FUNDINGMODE_ID": not run |
| CON-4122 | `ADEMPIERE__A_DEPRECIATION_WORKFILE`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |

## Error handling

- No row is dropped by a filter.
- 30 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_DEPRECIATION_WORKFILE` — [model page](../../target/silver/tables/adempiere__a_depreciation_workfile.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_depreciation_workfile-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
