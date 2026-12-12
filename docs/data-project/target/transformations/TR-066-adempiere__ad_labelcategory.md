---
title: "TR-066 ADEMPIERE__AD_LABELCATEGORY"
order: 465
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.86d26e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-066 ADEMPIERE__AD_LABELCATEGORY

How `silver_ADEMPIERE.AD_LABELCATEGORY` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-066 |
| Input | `bronze_idem_ADEMPIERE.AD_LABELCATEGORY` (from [ADEMPIERE.AD_LABELCATEGORY](../../source/data-model/ad/ad_labelcategory.md)) |
| Output | `silver_ADEMPIERE.AD_LABELCATEGORY` — [model page](../../target/silver/tables/adempiere__ad_labelcategory.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_LABELCATEGORY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LABELCATEGORY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LABELCATEGORY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISCANBEUSEDINALLTABLES` = computed as `CASE "ISCANBEUSEDINALLTABLES" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_LABELCATEGORY_ID`, `AD_LABELCATEGORY_UU`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `NAME`, `AD_LABELSTYLE_ID`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1460 | `silver_ADEMPIERE.AD_LABELCATEGORY`: `AD_LABELCATEGORY_ID`, `NAME` never NULL. | not_null (2 columns): not run 2 |
| CON-2306 | `silver_ADEMPIERE.AD_LABELCATEGORY` has one row per `AD_LABELCATEGORY_ID`. | unique: not run |
| CON-3303 | `ADEMPIERE__AD_LABELCATEGORY`.`AD_LABELSTYLE_ID` references ADEMPIERE__AD_STYLE."AD_STYLE_ID". | relationships → ADEMPIERE__AD_STYLE."AD_STYLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LABELCATEGORY_ID; rows deleted in the source (tombstones).
- 4 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_LABELCATEGORY` — [model page](../../target/silver/tables/adempiere__ad_labelcategory.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_labelcategory-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
