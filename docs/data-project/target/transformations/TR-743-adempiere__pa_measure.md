---
title: "TR-743 ADEMPIERE__PA_MEASURE"
order: 1142
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.59e22a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-743 ADEMPIERE__PA_MEASURE

How `silver_ADEMPIERE.PA_MEASURE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-743 |
| Input | `bronze_idem_ADEMPIERE.PA_MEASURE` (from [ADEMPIERE.PA_MEASURE](../../source/data-model/pa/pa_measure.md)) |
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
| CON-2134 | `silver_ADEMPIERE.PA_MEASURE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `MEASUREDATATYPE`, `MEASURETYPE`, `NAME`, `PA_MEASURE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2977 | `silver_ADEMPIERE.PA_MEASURE` has one row per `PA_MEASURE_ID`. | unique: not run |
| CON-453 | `ADEMPIERE__PA_MEASURE`.`MEASUREDATATYPE`: accepted values `S` Status Qty/Amount, `T` Qty/Amount in Time (from application code). | accepted values `S` Status Qty/Amount, `T` Qty/Amount in Time: not run |
| CON-454 | `ADEMPIERE__PA_MEASURE`.`MEASURETYPE`: accepted values `A` Achievements, `C` Calculated, `M` Manual, `P` Project, `Q` Request, `R` Ratio, `U` User defined (from application code). | accepted values `A` Achievements, `C` Calculated, `M` Manual, `P` Project, `Q` Request, `R` Ratio, `U` User defined: not run |

- **6 foreign key rules** of one kind, like `ADEMPIERE__PA_MEASURE`.`C_PROJECTTYPE_ID` references ADEMPIERE__C_PROJECTTYPE."C_PROJECTTYPE_ID" on `C_PROJECTTYPE_ID`, `PA_BENCHMARK_ID`, `PA_HIERARCHY_ID`, `PA_MEASURECALC_ID`, `PA_RATIO_ID`, `R_REQUESTTYPE_ID` (CON-6073 to CON-6078; tests: not run 6).

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_MEASURE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 2 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.PA_MEASURE` — [model page](../../target/silver/tables/adempiere__pa_measure.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_measure-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
