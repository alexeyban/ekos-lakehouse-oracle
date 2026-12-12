---
title: "TR-157 ADEMPIERE__AD_STATUSLINE"
order: 556
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.8f252b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-157 ADEMPIERE__AD_STATUSLINE

How `silver_ADEMPIERE.AD_STATUSLINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-157 |
| Input | `bronze_idem_ADEMPIERE.AD_STATUSLINE` (from [ADEMPIERE.AD_STATUSLINE](../../source/data-model/ad/ad_statusline.md)) |
| Output | `silver_ADEMPIERE.AD_STATUSLINE` — [model page](../../target/silver/tables/adempiere__ad_statusline.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_STATUSLINE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_STATUSLINE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_STATUSLINE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_STATUSLINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_STATUSLINE_UU`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `NAME`, `UPDATED`, `UPDATEDBY`, `AD_MESSAGE_ID`, `SQLSTATEMENT` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1551 | `silver_ADEMPIERE.AD_STATUSLINE`: `AD_CLIENT_ID`, `AD_MESSAGE_ID`, `AD_ORG_ID`, `AD_STATUSLINE_ID`, `CREATED`, `CREATEDBY`, `ENTITYTYPE`, `ISACTIVE`, `NAME`, `SQLSTATEMENT`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2397 | `silver_ADEMPIERE.AD_STATUSLINE` has one row per `AD_STATUSLINE_ID`. | unique: not run |

- **7 foreign key rules** of one kind, like `ADEMPIERE__AD_STATUSLINE`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_MESSAGE_ID`, `AD_ORG_ID`, `AD_STYLE_ID`, `CREATEDBY`, `ENTITYTYPE`, `UPDATEDBY` (CON-3616 to CON-3622; tests: not run 7).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_STATUSLINE_ID; rows deleted in the source (tombstones).
- 20 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_STATUSLINE` — [model page](../../target/silver/tables/adempiere__ad_statusline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_statusline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
