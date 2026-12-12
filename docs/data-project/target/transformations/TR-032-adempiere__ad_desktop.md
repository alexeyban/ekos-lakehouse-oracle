---
title: "TR-032 ADEMPIERE__AD_DESKTOP"
order: 431
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.00331b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-032 ADEMPIERE__AD_DESKTOP

How `silver_ADEMPIERE.AD_DESKTOP` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-032 |
| Input | `bronze_idem_ADEMPIERE.AD_DESKTOP` (from [ADEMPIERE.AD_DESKTOP](../../source/data-model/ad/ad_desktop.md)) |
| Output | `silver_ADEMPIERE.AD_DESKTOP` — [model page](../../target/silver/tables/adempiere__ad_desktop.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_DESKTOP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_DESKTOP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_DESKTOP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_DESKTOP_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `AD_IMAGE_ID`, `AD_COLOR_ID` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1426 | `silver_ADEMPIERE.AD_DESKTOP`: `AD_CLIENT_ID`, `AD_DESKTOP_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2272 | `silver_ADEMPIERE.AD_DESKTOP` has one row per `AD_DESKTOP_ID`. | unique: not run |
| CON-3194 | `ADEMPIERE__AD_DESKTOP`.`AD_COLOR_ID` references ADEMPIERE__AD_COLOR."AD_COLOR_ID". | relationships → ADEMPIERE__AD_COLOR."AD_COLOR_ID": not run |
| CON-3195 | `ADEMPIERE__AD_DESKTOP`.`AD_IMAGE_ID` references ADEMPIERE__AD_IMAGE."AD_IMAGE_ID". | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_DESKTOP_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_DESKTOP` — [model page](../../target/silver/tables/adempiere__ad_desktop.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_desktop-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
