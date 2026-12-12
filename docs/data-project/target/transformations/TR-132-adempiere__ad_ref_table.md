---
title: "TR-132 ADEMPIERE__AD_REF_TABLE"
order: 531
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.29a6ec
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-132 ADEMPIERE__AD_REF_TABLE

How `silver_ADEMPIERE.AD_REF_TABLE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-132 |
| Input | `bronze_idem_ADEMPIERE.AD_REF_TABLE` (from [ADEMPIERE.AD_REF_TABLE](../../source/data-model/ad/ad_ref_table.md)) |
| Output | `silver_ADEMPIERE.AD_REF_TABLE` — [model page](../../target/silver/tables/adempiere__ad_ref_table.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_REF_TABLE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_REFERENCE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_REFERENCE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISVALUEDISPLAYED` = computed as `CASE "ISVALUEDISPLAYED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_REFERENCE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_TABLE_ID`, `AD_KEY`, `AD_DISPLAY`, `WHERECLAUSE`, `ORDERBYCLAUSE` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1526 | `silver_ADEMPIERE.AD_REF_TABLE`: `AD_CLIENT_ID`, `AD_DISPLAY`, `AD_KEY`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `ISVALUEDISPLAYED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2372 | `silver_ADEMPIERE.AD_REF_TABLE` has one row per `AD_REFERENCE_ID`. | unique: not run |

- **9 foreign key rules** of one kind, like `ADEMPIERE__AD_REF_TABLE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_DISPLAY`, `AD_INFOWINDOW_ID`, `AD_KEY`, `AD_ORG_ID`, `AD_REFERENCE_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `ENTITYTYPE` (CON-3541 to CON-3549; tests: not run 9).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_REFERENCE_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_REF_TABLE` — [model page](../../target/silver/tables/adempiere__ad_ref_table.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_ref_table-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
