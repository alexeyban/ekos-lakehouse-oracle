---
title: "TR-028 ADEMPIERE__AD_CTXHELP"
order: 427
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.0c580c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-028 ADEMPIERE__AD_CTXHELP

How `silver_ADEMPIERE.AD_CTXHELP` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-028 |
| Input | `bronze_idem_ADEMPIERE.AD_CTXHELP` (from [ADEMPIERE.AD_CTXHELP](../../source/data-model/ad/ad_ctxhelp.md)) |
| Output | `silver_ADEMPIERE.AD_CTXHELP` — [model page](../../target/silver/tables/adempiere__ad_ctxhelp.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_CTXHELP`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_CTXHELP_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_CTXHELP_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_CTXHELP_ID`, `AD_CTXHELP_UU`, `AD_FORM_ID`, `AD_ORG_ID`, `AD_PROCESS_ID`, `AD_TAB_ID`, `CREATED`, `CREATEDBY`, `CTXTYPE`, `DESCRIPTION`, `NAME` and 6 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-021 | `ADEMPIERE__AD_CTXHELP`.`CTXTYPE`: accepted values `A` All, `F` Form, `H` Home, `I` Info, `K` Task, `N` Node, `P` Process, `T` Tab, `W` Workflow (from application code). | accepted values `A` All, `F` Form, `H` Home, `I` Info, `K` Task, `N` Node, `P` Process, `T` Tab, `W` Workflow: not run |
| CON-1422 | `silver_ADEMPIERE.AD_CTXHELP`: `AD_CLIENT_ID`, `AD_CTXHELP_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-2268 | `silver_ADEMPIERE.AD_CTXHELP` has one row per `AD_CTXHELP_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_CTXHELP_ID; rows deleted in the source (tombstones).
- 10 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.AD_CTXHELP` — [model page](../../target/silver/tables/adempiere__ad_ctxhelp.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_ctxhelp-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
