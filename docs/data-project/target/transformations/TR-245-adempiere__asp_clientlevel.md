---
title: "TR-245 ADEMPIERE__ASP_CLIENTLEVEL"
order: 644
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.0fd6da
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-245 ADEMPIERE__ASP_CLIENTLEVEL

How `silver_ADEMPIERE.ASP_CLIENTLEVEL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-245 |
| Input | `bronze_idem_ADEMPIERE.ASP_CLIENTLEVEL` (from [ADEMPIERE.ASP_CLIENTLEVEL](../../source/data-model/asp/asp_clientlevel.md)) |
| Output | `silver_ADEMPIERE.ASP_CLIENTLEVEL` — [model page](../../target/silver/tables/adempiere__asp_clientlevel.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.ASP_CLIENTLEVEL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `ASP_CLIENTLEVEL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `ASP_CLIENTLEVEL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `ASP_CLIENTLEVEL_ID`, `ASP_LEVEL_ID`, `ASP_MODULE_ID`, `CREATED`, `CREATEDBY`, `HELP`, `UPDATED`, `UPDATEDBY`, `ASP_CLIENTLEVEL_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1639 | `silver_ADEMPIERE.ASP_CLIENTLEVEL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASP_CLIENTLEVEL_ID`, `ASP_LEVEL_ID`, `ASP_MODULE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (10 columns): not run 10 |
| CON-2484 | `silver_ADEMPIERE.ASP_CLIENTLEVEL` has one row per `ASP_CLIENTLEVEL_ID`. | unique: not run |
| CON-3942 | `ADEMPIERE__ASP_CLIENTLEVEL`.`ASP_LEVEL_ID` references ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID". | relationships → ADEMPIERE__ASP_LEVEL."ASP_LEVEL_ID": not run |
| CON-3943 | `ADEMPIERE__ASP_CLIENTLEVEL`.`ASP_MODULE_ID` references ADEMPIERE__ASP_MODULE."ASP_MODULE_ID". | relationships → ADEMPIERE__ASP_MODULE."ASP_MODULE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each ASP_CLIENTLEVEL_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.ASP_CLIENTLEVEL` — [model page](../../target/silver/tables/adempiere__asp_clientlevel.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__asp_clientlevel-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
