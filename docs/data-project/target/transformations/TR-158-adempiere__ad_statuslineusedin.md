---
title: "TR-158 ADEMPIERE__AD_STATUSLINEUSEDIN"
order: 557
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2d89df
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-158 ADEMPIERE__AD_STATUSLINEUSEDIN

How `silver_ADEMPIERE.AD_STATUSLINEUSEDIN` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-158 |
| Input | `bronze_idem_ADEMPIERE.AD_STATUSLINEUSEDIN` (from [ADEMPIERE.AD_STATUSLINEUSEDIN](../../source/data-model/ad/ad_statuslineusedin.md)) |
| Output | `silver_ADEMPIERE.AD_STATUSLINEUSEDIN` — [model page](../../target/silver/tables/adempiere__ad_statuslineusedin.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_STATUSLINEUSEDIN`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_STATUSLINEUSEDIN_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_STATUSLINEUSEDIN_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISSTATUSLINE` = computed as `CASE "ISSTATUSLINE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_STATUSLINEUSEDIN_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_STATUSLINEUSEDIN_UU`, `AD_STATUSLINE_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WINDOW_ID`, `AD_TAB_ID`, `SEQNO` and 3 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1552 | `silver_ADEMPIERE.AD_STATUSLINEUSEDIN`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_STATUSLINEUSEDIN_ID`, `AD_STATUSLINE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISSTATUSLINE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2398 | `silver_ADEMPIERE.AD_STATUSLINEUSEDIN` has one row per `AD_STATUSLINEUSEDIN_ID`. | unique: not run |

- **10 foreign key rules** of one kind, like `ADEMPIERE__AD_STATUSLINEUSEDIN`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_INFOWINDOW_ID`, `AD_ORG_ID`, `AD_STATUSLINE_ID`, `AD_TABLE_ID`, `AD_TAB_ID`, `AD_WINDOW_ID`, `CREATEDBY`, `ENTITYTYPE`, `UPDATEDBY` (CON-3623 to CON-3632; tests: not run 10).

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_STATUSLINEUSEDIN_ID; rows deleted in the source (tombstones).
- 21 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_STATUSLINEUSEDIN` — [model page](../../target/silver/tables/adempiere__ad_statuslineusedin.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_statuslineusedin-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
