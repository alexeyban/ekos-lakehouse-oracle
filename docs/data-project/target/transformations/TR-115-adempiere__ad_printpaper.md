---
title: "TR-115 ADEMPIERE__AD_PRINTPAPER"
order: 514
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.e0ba2e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-115 ADEMPIERE__AD_PRINTPAPER

|  |  |
|---|---|
| ID | TR-115 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTPAPER` (from [ADEMPIERE.AD_PRINTPAPER](../../source/tables/adempiere.ad_printpaper.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTPAPER` — [model page](../../target/silver/tables/adempiere__ad_printpaper.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTPAPER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PRINTPAPER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PRINTPAPER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISLANDSCAPE` = computed as `CASE "ISLANDSCAPE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
14. (result) Pass through `AD_PRINTPAPER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `CODE`, `MARGINTOP`, `MARGINLEFT` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-061 | `ADEMPIERE__AD_PRINTPAPER`.`DIMENSIONUNITS`: accepted_values ['I', 'M'] (from application code). | accepted_values ['I', 'M']: not run |
| CON-1814 | `silver_ADEMPIERE.AD_PRINTPAPER` has one row per `AD_PRINTPAPER_ID`. | unique: not run |
| CON-968 | `silver_ADEMPIERE.AD_PRINTPAPER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_PRINTPAPER_ID`, `CODE`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `ISLANDSCAPE`, `MARGINBOTTOM`, `MARGINLEFT`, `MARGINRIGHT`, `MARGINTOP`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (16 columns): not run 16 |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PRINTPAPER_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_PRINTPAPER` — [model page](../../target/silver/tables/adempiere__ad_printpaper.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_printpaper-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
