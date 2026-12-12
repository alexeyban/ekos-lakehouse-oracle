---
title: "TR-112 ADEMPIERE__AD_PRINTLABEL"
order: 511
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.1a9cbe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-112 ADEMPIERE__AD_PRINTLABEL

How `silver_ADEMPIERE.AD_PRINTLABEL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-112 |
| Input | `bronze_idem_ADEMPIERE.AD_PRINTLABEL` (from [ADEMPIERE.AD_PRINTLABEL](../../source/data-model/ad/ad_printlabel.md)) |
| Output | `silver_ADEMPIERE.AD_PRINTLABEL` — [model page](../../target/silver/tables/adempiere__ad_printlabel.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_PRINTLABEL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_PRINTLABEL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_PRINTLABEL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISLANDSCAPE` = computed as `CASE "ISLANDSCAPE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_PRINTLABEL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `AD_TABLE_ID`, `PRINTERNAME`, `LABELHEIGHT` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1506 | `silver_ADEMPIERE.AD_PRINTLABEL`: `AD_CLIENT_ID`, `AD_LABELPRINTER_ID`, `AD_ORG_ID`, `AD_PRINTLABEL_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISLANDSCAPE`, `LABELHEIGHT`, `LABELWIDTH`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2352 | `silver_ADEMPIERE.AD_PRINTLABEL` has one row per `AD_PRINTLABEL_ID`. | unique: not run |
| CON-3474 | `ADEMPIERE__AD_PRINTLABEL`.`AD_LABELPRINTER_ID` references ADEMPIERE__AD_LABELPRINTER."AD_LABELPRINTER_ID". | relationships → ADEMPIERE__AD_LABELPRINTER."AD_LABELPRINTER_ID": not run |
| CON-3475 | `ADEMPIERE__AD_PRINTLABEL`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_PRINTLABEL_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_PRINTLABEL` — [model page](../../target/silver/tables/adempiere__ad_printlabel.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_printlabel-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
