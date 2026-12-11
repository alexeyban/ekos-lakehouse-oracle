---
title: "TR-276 ADEMPIERE__A_ASSET_REVAL_ENTRY"
order: 675
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f4d766
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-276 ADEMPIERE__A_ASSET_REVAL_ENTRY

|  |  |
|---|---|
| ID | TR-276 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_REVAL_ENTRY` (from [ADEMPIERE.A_ASSET_REVAL_ENTRY](../../source/tables/adempiere.a_asset_reval_entry.md)) |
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
| BR-195 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`A_REVAL_CAL_METHOD`: accepted_values ['DFT', 'IDF', 'YBF'] (from application code). | accepted_values ['DFT', 'IDF', 'YBF']: not run |
| BR-196 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`A_REVAL_EFFECTIVE_DATE`: accepted_values ['DA', 'RD', 'SD'] (from application code). | accepted_values ['DA', 'RD', 'SD']: not run |
| BR-197 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`A_REVAL_MULTIPLIER`: accepted_values ['FAC', 'IND'] (from application code). | accepted_values ['FAC', 'IND']: not run |
| BR-198 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`A_REV_CODE`: accepted_values ['R01', 'R02', 'R03'] (from application code). | accepted_values ['R01', 'R02', 'R03']: not run |
| BR-199 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| CON-1129 | `silver_ADEMPIERE.A_ASSET_REVAL_ENTRY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_REVAL_ENTRY_ID`, `A_EFFECTIVE_DATE`, `A_REVAL_CAL_METHOD`, `A_REVAL_EFFECTIVE_DATE`, `A_REVAL_MULTIPLIER`, `A_REV_CODE`, `CREATED`, `CREATEDBY`, `C_CURRENCY_ID`, `DESCRIPTION`, `DOCUMENTNO`, `ISACTIVE`, `POSTINGTYPE`, `PROCESSED`, `PROCESSING`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (19 columns): not run 19 |
| CON-1974 | `silver_ADEMPIERE.A_ASSET_REVAL_ENTRY` has one row per `A_ASSET_REVAL_ENTRY_ID`. | unique: not run |
| CON-3540 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`C_ACCTSCHEMA_ID` references ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID". | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID": not run |
| CON-3541 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`C_CURRENCY_ID` references ADEMPIERE__C_CURRENCY."C_CURRENCY_ID". | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID": not run |
| CON-3542 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`C_DOCTYPE_ID` references ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID". | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID": not run |
| CON-3543 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`C_PERIOD_ID` references ADEMPIERE__C_PERIOD."C_PERIOD_ID". | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID": not run |
| CON-3544 | `ADEMPIERE__A_ASSET_REVAL_ENTRY`.`GL_CATEGORY_ID` references ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID". | relationships → ADEMPIERE__GL_CATEGORY."GL_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_REVAL_ENTRY_ID; rows deleted in the source (tombstones).
- 25 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 5 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.A_ASSET_REVAL_ENTRY` — [model page](../../target/silver/tables/adempiere__a_asset_reval_entry.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__a_asset_reval_entry-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
