---
title: "TR-746 ADEMPIERE__PA_RATIOELEMENT"
order: 1145
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.9b18a3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-746 ADEMPIERE__PA_RATIOELEMENT

|  |  |
|---|---|
| ID | TR-746 |
| Input | `bronze_idem_ADEMPIERE.PA_RATIOELEMENT` (from [ADEMPIERE.PA_RATIOELEMENT](../../source/tables/adempiere.pa_ratioelement.md)) |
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
| BR-455 | `ADEMPIERE__PA_RATIOELEMENT`.`POSTINGTYPE`: accepted_values ['A', 'B', 'E', 'R', 'S'] (from application code). | accepted_values ['A', 'B', 'E', 'R', 'S']: not run |
| BR-456 | `ADEMPIERE__PA_RATIOELEMENT`.`RATIOELEMENTTYPE`: accepted_values ['A', 'C', 'R', 'X'] (from application code). | accepted_values ['A', 'C', 'R', 'X']: not run |
| BR-457 | `ADEMPIERE__PA_RATIOELEMENT`.`RATIOOPERAND`: accepted_values ['D', 'M', 'N', 'P'] (from application code). | accepted_values ['D', 'M', 'N', 'P']: not run |
| CON-1596 | `silver_ADEMPIERE.PA_RATIOELEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `PA_RATIOELEMENT_ID`, `PA_RATIO_ID`, `RATIOELEMENTTYPE`, `RATIOOPERAND`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2439 | `silver_ADEMPIERE.PA_RATIOELEMENT` has one row per `PA_RATIOELEMENT_ID`. | unique: not run |
| CON-5541 | `ADEMPIERE__PA_RATIOELEMENT`.`ACCOUNT_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-5542 | `ADEMPIERE__PA_RATIOELEMENT`.`PA_MEASURECALC_ID` references ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID". | relationships → ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID": not run |
| CON-5543 | `ADEMPIERE__PA_RATIOELEMENT`.`PA_RATIOUSED_ID` references ADEMPIERE__PA_RATIO."PA_RATIO_ID". | relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID": not run |
| CON-5544 | `ADEMPIERE__PA_RATIOELEMENT`.`PA_RATIO_ID` references ADEMPIERE__PA_RATIO."PA_RATIO_ID". | relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_RATIOELEMENT_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_RATIOELEMENT` — [model page](../../target/silver/tables/adempiere__pa_ratioelement.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_ratioelement-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
