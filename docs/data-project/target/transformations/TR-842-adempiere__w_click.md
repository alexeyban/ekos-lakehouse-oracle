---
title: "TR-842 ADEMPIERE__W_CLICK"
order: 1241
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a8c74e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-842 ADEMPIERE__W_CLICK

How `silver_ADEMPIERE.W_CLICK` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-842 |
| Input | `bronze_idem_ADEMPIERE.W_CLICK` (from [ADEMPIERE.W_CLICK](../../source/data-model/w/w_click.md)) |
| Output | `silver_ADEMPIERE.W_CLICK` — [model page](../../target/silver/tables/adempiere__w_click.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.W_CLICK`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `W_CLICK_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `W_CLICK_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `W_CLICK_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `TARGETURL`, `REFERRER`, `REMOTE_HOST`, `REMOTE_ADDR`, `USERAGENT` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2233 | `silver_ADEMPIERE.W_CLICK`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PROCESSED`, `UPDATED`, `UPDATEDBY`, `W_CLICK_ID` never NULL. | not_null (9 columns): not run 9 |
| CON-3076 | `silver_ADEMPIERE.W_CLICK` has one row per `W_CLICK_ID`. | unique: not run |
| CON-6465 | `ADEMPIERE__W_CLICK`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-6466 | `ADEMPIERE__W_CLICK`.`W_CLICKCOUNT_ID` references ADEMPIERE__W_CLICKCOUNT."W_CLICKCOUNT_ID". | relationships → ADEMPIERE__W_CLICKCOUNT."W_CLICKCOUNT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each W_CLICK_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.W_CLICK` — [model page](../../target/silver/tables/adempiere__w_click.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__w_click-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
