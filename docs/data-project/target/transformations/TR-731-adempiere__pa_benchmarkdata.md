---
title: "TR-731 ADEMPIERE__PA_BENCHMARKDATA"
order: 1130
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.537187
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-731 ADEMPIERE__PA_BENCHMARKDATA

How `silver_ADEMPIERE.PA_BENCHMARKDATA` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-731 |
| Input | `bronze_idem_ADEMPIERE.PA_BENCHMARKDATA` (from [ADEMPIERE.PA_BENCHMARKDATA](../../source/data-model/pa/pa_benchmarkdata.md)) |
| Output | `silver_ADEMPIERE.PA_BENCHMARKDATA` — [model page](../../target/silver/tables/adempiere__pa_benchmarkdata.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PA_BENCHMARKDATA`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PA_BENCHMARKDATA_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PA_BENCHMARKDATA_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PA_BENCHMARKDATA_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `PA_BENCHMARK_ID`, `BENCHMARKDATE`, `BENCHMARKVALUE` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2122 | `silver_ADEMPIERE.PA_BENCHMARKDATA`: `AD_CLIENT_ID`, `AD_ORG_ID`, `BENCHMARKDATE`, `BENCHMARKVALUE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `PA_BENCHMARKDATA_ID`, `PA_BENCHMARK_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2965 | `silver_ADEMPIERE.PA_BENCHMARKDATA` has one row per `PA_BENCHMARKDATA_ID`. | unique: not run |
| CON-6011 | `ADEMPIERE__PA_BENCHMARKDATA`.`PA_BENCHMARK_ID` references ADEMPIERE__PA_BENCHMARK."PA_BENCHMARK_ID". | relationships → ADEMPIERE__PA_BENCHMARK."PA_BENCHMARK_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PA_BENCHMARKDATA_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PA_BENCHMARKDATA` — [model page](../../target/silver/tables/adempiere__pa_benchmarkdata.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pa_benchmarkdata-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
