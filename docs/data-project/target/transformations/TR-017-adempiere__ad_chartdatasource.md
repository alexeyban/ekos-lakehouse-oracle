---
title: "TR-017 ADEMPIERE__AD_CHARTDATASOURCE"
order: 416
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cfefb8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-017 ADEMPIERE__AD_CHARTDATASOURCE

How `silver_ADEMPIERE.AD_CHARTDATASOURCE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-017 |
| Input | `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE` (from [ADEMPIERE.AD_CHARTDATASOURCE](../../source/data-model/ad/ad_chartdatasource.md)) |
| Output | `silver_ADEMPIERE.AD_CHARTDATASOURCE` — [model page](../../target/silver/tables/adempiere__ad_chartdatasource.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_CHARTDATASOURCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_CHARTDATASOURCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CHARTDATASOURCE_ID`, `AD_CHART_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CATEGORYCOLUMN`, `CREATED`, `CREATEDBY`, `DATECOLUMN`, `DESCRIPTION`, `ENTITYTYPE`, `FROMCLAUSE` and 9 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1411 | `silver_ADEMPIERE.AD_CHARTDATASOURCE`: `AD_CHARTDATASOURCE_ID`, `AD_CHART_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `FROMCLAUSE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUECOLUMN` never NULL. | not_null (13 columns): not run 13 |
| CON-2257 | `silver_ADEMPIERE.AD_CHARTDATASOURCE` has one row per `AD_CHARTDATASOURCE_ID`. | unique: not run |
| CON-3119 | `ADEMPIERE__AD_CHARTDATASOURCE`.`AD_CHART_ID` references ADEMPIERE__AD_CHART."AD_CHART_ID". | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID": not run |
| CON-3120 | `ADEMPIERE__AD_CHARTDATASOURCE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3121 | `ADEMPIERE__AD_CHARTDATASOURCE`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_CHARTDATASOURCE_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_CHARTDATASOURCE` — [model page](../../target/silver/tables/adempiere__ad_chartdatasource.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_chartdatasource-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
