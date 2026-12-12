---
title: "TR-746 ADEMPIERE__PA_RATIOELEMENT"
order: 1145
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cf76c0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-746 ADEMPIERE__PA_RATIOELEMENT

How `silver_ADEMPIERE.PA_RATIOELEMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-746 |
| Input | `bronze_idem_ADEMPIERE.PA_RATIOELEMENT` (from [ADEMPIERE.PA_RATIOELEMENT](../../source/data-model/pa/pa_ratioelement.md)) |
| Output | `silver_ADEMPIERE.PA_RATIOELEMENT` — [model page](../../target/silver/tables/adempiere__pa_ratioelement.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_RATIOELEMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_RATIOELEMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_RATIOELEMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_RATIOELEMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `PA_RATIO_ID`, `RATIOOPERAND`, `RATIOELEMENTTYPE` and 7 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2137 | `silver_ADEMPIERE.PA_RATIOELEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `PA_RATIOELEMENT_ID`, `PA_RATIO_ID`, `RATIOELEMENTTYPE`, `RATIOOPERAND`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2980 | `silver_ADEMPIERE.PA_RATIOELEMENT` has one row per `PA_RATIOELEMENT_ID`. | unique: not run |
| CON-455 | `ADEMPIERE__PA_RATIOELEMENT`.`POSTINGTYPE`: accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical (from application code). | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical: not run |
| CON-456 | `ADEMPIERE__PA_RATIOELEMENT`.`RATIOELEMENTTYPE`: accepted values `A` Account Value, `C` Constant, `R` Ratio, `X` Calculation (from application code). | accepted values `A` Account Value, `C` Constant, `R` Ratio, `X` Calculation: not run |
| CON-457 | `ADEMPIERE__PA_RATIOELEMENT`.`RATIOOPERAND`: accepted values `D` Divide, `M` Multiply, `N` Minus, `P` Plus (from application code). | accepted values `D` Divide, `M` Multiply, `N` Minus, `P` Plus: not run |
| CON-6082 | `ADEMPIERE__PA_RATIOELEMENT`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-6083 | `ADEMPIERE__PA_RATIOELEMENT`.`PA_MEASURECALC_ID` references ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID". | relationships → ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID": not run |
| CON-6084 | `ADEMPIERE__PA_RATIOELEMENT`.`PA_RATIOUSED_ID` references ADEMPIERE__PA_RATIO."PA_RATIO_ID". | relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID": not run |
| CON-6085 | `ADEMPIERE__PA_RATIOELEMENT`.`PA_RATIO_ID` references ADEMPIERE__PA_RATIO."PA_RATIO_ID". | relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_RATIOELEMENT_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_RATIOELEMENT` — [model page](../../target/silver/tables/adempiere__pa_ratioelement.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_ratioelement-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
