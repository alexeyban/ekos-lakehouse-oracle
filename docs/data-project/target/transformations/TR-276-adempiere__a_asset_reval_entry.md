---
title: "TR-276 ADEMPIERE__A_ASSET_REVAL_ENTRY"
order: 675
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.4b041f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-276 ADEMPIERE__A_ASSET_REVAL_ENTRY

How `silver_ADEMPIERE.A_ASSET_REVAL_ENTRY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-276 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_REVAL_ENTRY` (from [ADEMPIERE.A_ASSET_REVAL_ENTRY](../../source/data-model/a/a_asset_reval_entry.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_REVAL_ENTRY` — [model page](../../target/silver/tables/adempiere__a_asset_reval_entry.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_REVAL_ENTRY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_REVAL_ENTRY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_REVAL_ENTRY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `A_ASSET_REVAL_ENTRY_ID`, `AD_CLIENT_ID`, `A_EFFECTIVE_DATE`, `A_REVAL_CAL_METHOD`, `A_REVAL_MULTIPLIER`, `C_CURRENCY_ID`, `C_PERIOD_ID`, `CREATEDBY`, `DATEDOC`, `UPDATEDBY`, `UPDATED`, `POSTINGTYPE` and 11 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1670 | `silver_ADEMPIERE.A_ASSET_REVAL_ENTRY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_REVAL_ENTRY_ID`, `A_EFFECTIVE_DATE`, `A_REVAL_CAL_METHOD`, `A_REVAL_EFFECTIVE_DATE`, `A_REVAL_MULTIPLIER`, `A_REV_CODE`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `DESCRIPTION`, `DOCUMENTNO`, `ISACTIVE`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-195 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`A_REVAL_CAL_METHOD`: accepted values `DFT` Default, `IDF` Inception to date, `YBF` Year Balances (from application code). | accepted values `DFT` Default, `IDF` Inception to date, `YBF` Year Balances: not run |
| CON-196 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`A_REVAL_EFFECTIVE_DATE`: accepted values `DA` Date Acquired, `RD` Revaluation Date, `SD` Date Depreciation Started (from application code). | accepted values `DA` Date Acquired, `RD` Revaluation Date, `SD` Date Depreciation Started: not run |
| CON-197 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`A_REVAL_MULTIPLIER`: accepted values `FAC` Factor, `IND` Index (from application code). | accepted values `FAC` Factor, `IND` Index: not run |
| CON-198 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`A_REV_CODE`: accepted values `R01` Revaluation Code #1, `R02` Revaluation Code #2, `R03` Revaluation Code #3 (from application code). | accepted values `R01` Revaluation Code #1, `R02` Revaluation Code #2, `R03` Revaluation Code #3: not run |
| CON-199 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-2515 | `silver_ADEMPIERE.A_ASSET_REVAL_ENTRY` has one row per `A_ASSET_REVAL_ENTRY_ID`. | unique: not run |
| CON-4081 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-4082 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-4083 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-4084 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-4085 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`GL_CATEGORY_ID` references ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID". | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_REVAL_ENTRY_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_REVAL_ENTRY` — [model page](../../target/silver/tables/adempiere__a_asset_reval_entry.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_reval_entry-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
