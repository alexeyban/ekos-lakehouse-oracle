---
title: "TR-055 ADEMPIERE__AD_INDEXCOLUMN"
order: 454
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a94eb9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-055 ADEMPIERE__AD_INDEXCOLUMN

How `silver_ADEMPIERE.AD_INDEXCOLUMN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-055 |
| Input | `bronze_idem_ADEMPIERE.AD_INDEXCOLUMN` (from [ADEMPIERE.AD_INDEXCOLUMN](../../source/data-model/ad/ad_indexcolumn.md)) |
| Output | `silver_ADEMPIERE.AD_INDEXCOLUMN` — [model page](../../target/silver/tables/adempiere__ad_indexcolumn.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_INDEXCOLUMN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_INDEXCOLUMN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_INDEXCOLUMN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_INDEXCOLUMN_ID`, `AD_INDEXCOLUMN_UU`, `AD_ORG_ID`, `AD_TABLEINDEX_ID`, `COLUMNSQL`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `SEQNO`, `UPDATED` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1449 | `silver_ADEMPIERE.AD_INDEXCOLUMN`: `AD_CLIENT_ID`, `AD_INDEXCOLUMN_ID`, `AD_ORG_ID`, `AD_TABLEINDEX_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2295 | `silver_ADEMPIERE.AD_INDEXCOLUMN` has one row per `AD_INDEXCOLUMN_ID`. | unique: not run |
| CON-3255 | `ADEMPIERE__AD_INDEXCOLUMN`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-3256 | `ADEMPIERE__AD_INDEXCOLUMN`.`AD_TABLEINDEX_ID` references ADEMPIERE__AD_TABLEINDEX."AD_TABLEINDEX_ID". | relationships → ADEMPIERE__AD_TABLEINDEX."AD_TABLEINDEX_ID": not run |
| CON-3257 | `ADEMPIERE__AD_INDEXCOLUMN`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_INDEXCOLUMN_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_INDEXCOLUMN` — [model page](../../target/silver/tables/adempiere__ad_indexcolumn.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_indexcolumn-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
