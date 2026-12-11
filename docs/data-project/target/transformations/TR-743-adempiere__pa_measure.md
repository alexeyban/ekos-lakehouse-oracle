---
title: "TR-743 ADEMPIERE__PA_MEASURE"
order: 1142
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.f4b2fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-743 ADEMPIERE__PA_MEASURE

|  |  |
|---|---|
| ID | TR-743 |
| Input | `bronze_idem_ADEMPIERE.PA_MEASURE` (from [ADEMPIERE.PA_MEASURE](../../source/tables/adempiere.pa_measure.md)) |
| Output | `silver_ADEMPIERE.PA_MEASURE` — [model page](../../target/silver/tables/adempiere__pa_measure.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_MEASURE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_MEASURE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_MEASURE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_MEASURE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `MEASURETYPE`, `MANUALACTUAL`, `MANUALNOTE` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-453 | `ADEMPIERE__PA_MEASURE`.`MEASUREDATATYPE`: accepted_values ['S', 'T'] (from application code). | accepted_values ['S', 'T']: not run |
| BR-454 | `ADEMPIERE__PA_MEASURE`.`MEASURETYPE`: accepted_values ['A', 'C', 'M', 'P', 'Q', 'R', 'U'] (from application code). | accepted_values ['A', 'C', 'M', 'P', 'Q', 'R', 'U']: not run |
| CON-1593 | `silver_ADEMPIERE.PA_MEASURE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `MEASUREDATATYPE`, `MEASURETYPE`, `NAME`, `PA_MEASURE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2436 | `silver_ADEMPIERE.PA_MEASURE` has one row per `PA_MEASURE_ID`. | unique: not run |
| CON-5532 | `ADEMPIERE__PA_MEASURE`.`C_PROJECTTYPE_ID` references ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID". | relationships → ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID": not run |
| CON-5533 | `ADEMPIERE__PA_MEASURE`.`PA_BENCHMARK_ID` references ADEMPIERE__PA_BENCHMARK."PA_BENCHMARK_ID". | relationships → ADEMPIERE__PA_BENCHMARK."PA_BENCHMARK_ID": not run |
| CON-5534 | `ADEMPIERE__PA_MEASURE`.`PA_HIERARCHY_ID` references ADEMPIERE__PA_HIERARCHY."PA_HIERARCHY_ID". | relationships → ADEMPIERE__PA_HIERARCHY."PA_HIERARCHY_ID": not run |
| CON-5535 | `ADEMPIERE__PA_MEASURE`.`PA_MEASURECALC_ID` references ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID". | relationships → ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID": not run |
| CON-5536 | `ADEMPIERE__PA_MEASURE`.`PA_RATIO_ID` references ADEMPIERE__PA_RATIO."PA_RATIO_ID". | relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID": not run |
| CON-5537 | `ADEMPIERE__PA_MEASURE`.`R_REQUESTTYPE_ID` references ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID". | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_MEASURE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_MEASURE` — [model page](../../target/silver/tables/adempiere__pa_measure.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__pa_measure-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
