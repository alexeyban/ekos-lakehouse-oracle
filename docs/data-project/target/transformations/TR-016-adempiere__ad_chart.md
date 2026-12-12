---
title: "TR-016 ADEMPIERE__AD_CHART"
order: 415
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7cdeef
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-016 ADEMPIERE__AD_CHART

How `silver_ADEMPIERE.AD_CHART` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-016 |
| Input | `bronze_idem_ADEMPIERE.AD_CHART` (from [ADEMPIERE.AD_CHART](../../source/data-model/ad/ad_chart.md)) |
| Output | `silver_ADEMPIERE.AD_CHART` — [model page](../../target/silver/tables/adempiere__ad_chart.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_CHART`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_CHART_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_CHART_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDISPLAYLEGEND` = computed as `CASE "ISDISPLAYLEGEND" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISTIMESERIES` = computed as `CASE "ISTIMESERIES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CHART_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CHARTTYPE`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `NAME`, `UPDATED`, `UPDATEDBY`, `WINHEIGHT`, `CHARTORIENTATION` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-009 | `ADEMPIERE__AD_CHART`.`CHARTORIENTATION`: accepted values `H` Horizontal, `V` Vertical (from application code). | accepted values `H` Horizontal, `V` Vertical: not run |
| CON-010 | `ADEMPIERE__AD_CHART`.`CHARTTYPE`: accepted values `AC` Area Chart, `AS` Stacked Area Chart, `B3` 3D Bar Chart, `B4` 3D Stacked Bar Chart, `BC` Bar Chart, `BS` Stacked Bar Chart, `L3` 3D Line Chart, `LC` Line Chart, `P3` 3D Pie Chart, `PC` Pie Chart, `RC` Ring Chart, `WC` Waterfall Chart (from application code). | accepted values `AC` Area Chart, `AS` Stacked Area Chart, `B3` 3D Bar Chart, `B4` 3D Stacked Bar Chart, `BC` Bar Chart, `BS` Stacked Bar Chart, `L3` 3D Line Chart, `LC` Line Chart, `P3` 3D Pie Chart, `PC` Pie Chart, `RC` Ring Chart, `WC` Waterfall Chart: not run |
| CON-011 | `ADEMPIERE__AD_CHART`.`TIMEUNIT`: accepted values `D` Day, `M` Month, `Q` Quarter, `W` Week, `Y` Year (from application code). | accepted values `D` Day, `M` Month, `Q` Quarter, `W` Week, `Y` Year: not run |
| CON-1410 | `silver_ADEMPIERE.AD_CHART`: `AD_CHART_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CHARTORIENTATION`, `CHARTTYPE`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISDISPLAYLEGEND`, `ISTIMESERIES`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2256 | `silver_ADEMPIERE.AD_CHART` has one row per `AD_CHART_ID`. | unique: not run |
| CON-3118 | `ADEMPIERE__AD_CHART`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_CHART_ID; rows deleted in the source (tombstones).
- 15 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 3 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_CHART` — [model page](../../target/silver/tables/adempiere__ad_chart.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_chart-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
