---
title: "TR-248 ADEMPIERE__ASP_LEVEL"
order: 647
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.328117
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-248 ADEMPIERE__ASP_LEVEL

|  |  |
|---|---|
| ID | TR-248 |
| Input | `bronze_idem_ADEMPIERE.ASP_LEVEL` (from [ADEMPIERE.ASP_LEVEL](../../source/tables/adempiere.asp_level.md)) |
| Output | `silver_ADEMPIERE.ASP_LEVEL` — [model page](../../target/silver/tables/adempiere__asp_level.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.ASP_LEVEL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `ASP_LEVEL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `ASP_LEVEL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `ASP_LEVEL_ID`, `ASP_MODULE_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1101 | `silver_ADEMPIERE.ASP_LEVEL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASP_LEVEL_ID`, `ASP_MODULE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |
| CON-1946 | `silver_ADEMPIERE.ASP_LEVEL` has one row per `ASP_LEVEL_ID`. | unique: not run |
| CON-3407 | `ADEMPIERE__ASP_LEVEL`.`ASP_MODULE_ID` references ADEMPIERE__ASP_MODULE."ASP_MODULE_ID". | relationships → ADEMPIERE__ASP_MODULE."ASP_MODULE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each ASP_LEVEL_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.ASP_LEVEL` — [model page](../../target/silver/tables/adempiere__asp_level.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__asp_level-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
