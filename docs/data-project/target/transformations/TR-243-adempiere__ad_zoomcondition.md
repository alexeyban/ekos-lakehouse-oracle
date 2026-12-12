---
title: "TR-243 ADEMPIERE__AD_ZOOMCONDITION"
order: 642
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a96c9e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-243 ADEMPIERE__AD_ZOOMCONDITION

How `silver_ADEMPIERE.AD_ZOOMCONDITION` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-243 |
| Input | `bronze_idem_ADEMPIERE.AD_ZOOMCONDITION` (from [ADEMPIERE.AD_ZOOMCONDITION](../../source/data-model/ad/ad_zoomcondition.md)) |
| Output | `silver_ADEMPIERE.AD_ZOOMCONDITION` — [model page](../../target/silver/tables/adempiere__ad_zoomcondition.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_ZOOMCONDITION`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_ZOOMCONDITION_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_ZOOMCONDITION_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `AD_ZOOMCONDITION_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `UPDATED`, `UPDATEDBY`, `SEQNO`, `WHERECLAUSE` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1637 | `silver_ADEMPIERE.AD_ZOOMCONDITION`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `AD_WINDOW_ID`, `AD_ZOOMCONDITION_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2482 | `silver_ADEMPIERE.AD_ZOOMCONDITION` has one row per `AD_ZOOMCONDITION_ID`. | unique: not run |
| CON-3930 | `ADEMPIERE__AD_ZOOMCONDITION`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-3931 | `ADEMPIERE__AD_ZOOMCONDITION`.`AD_WINDOW_ID` references ADEMPIERE__AD_WINDOW."AD_WINDOW_ID". | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID": not run |
| CON-3932 | `ADEMPIERE__AD_ZOOMCONDITION`.`ENTITYTYPE` references ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE". | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_ZOOMCONDITION_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_ZOOMCONDITION` — [model page](../../target/silver/tables/adempiere__ad_zoomcondition.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_zoomcondition-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
