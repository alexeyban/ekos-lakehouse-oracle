---
title: "TR-065 ADEMPIERE__AD_LABELASSIGNMENT"
order: 464
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.cb85c5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-065 ADEMPIERE__AD_LABELASSIGNMENT

How `silver_ADEMPIERE.AD_LABELASSIGNMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-065 |
| Input | `bronze_idem_ADEMPIERE.AD_LABELASSIGNMENT` (from [ADEMPIERE.AD_LABELASSIGNMENT](../../source/data-model/ad/ad_labelassignment.md)) |
| Output | `silver_ADEMPIERE.AD_LABELASSIGNMENT` — [model page](../../target/silver/tables/adempiere__ad_labelassignment.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_LABELASSIGNMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LABELASSIGNMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LABELASSIGNMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_LABELASSIGNMENT_ID`, `AD_LABELASSIGNMENT_UU`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DESCRIPTION`, `AD_LABEL_ID`, `AD_TABLE_ID`, `RECORD_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1459 | `silver_ADEMPIERE.AD_LABELASSIGNMENT`: `AD_LABELASSIGNMENT_ID`, `AD_LABEL_ID`, `AD_TABLE_ID` never NULL. | not_null (3 columns): not run 3 |
| CON-2305 | `silver_ADEMPIERE.AD_LABELASSIGNMENT` has one row per `AD_LABELASSIGNMENT_ID`. | unique: not run |
| CON-3301 | `ADEMPIERE__AD_LABELASSIGNMENT`.`AD_LABEL_ID` references ADEMPIERE__AD_LABEL."AD_LABEL_ID". | relationships → ADEMPIERE__AD_LABEL."AD_LABEL_ID": not run |
| CON-3302 | `ADEMPIERE__AD_LABELASSIGNMENT`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LABELASSIGNMENT_ID; rows deleted in the source (tombstones).
- 6 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_LABELASSIGNMENT` — [model page](../../target/silver/tables/adempiere__ad_labelassignment.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_labelassignment-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
