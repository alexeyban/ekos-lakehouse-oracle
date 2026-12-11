---
title: "TR-249 ADEMPIERE__ASP_MODULE"
order: 648
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.1d1996
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-249 ADEMPIERE__ASP_MODULE

|  |  |
|---|---|
| ID | TR-249 |
| Input | `bronze_idem_ADEMPIERE.ASP_MODULE` (from [ADEMPIERE.ASP_MODULE](../../source/tables/adempiere.asp_module.md)) |
| Output | `silver_ADEMPIERE.ASP_MODULE` — [model page](../../target/silver/tables/adempiere__asp_module.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.ASP_MODULE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `ASP_MODULE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `ASP_MODULE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `ASP_MODULE_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE`, `ASP_MODULE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1102 | `silver_ADEMPIERE.ASP_MODULE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `ASP_MODULE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (10 columns): not run 10 |
| CON-1947 | `silver_ADEMPIERE.ASP_MODULE` has one row per `ASP_MODULE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each ASP_MODULE_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.ASP_MODULE` — [model page](../../target/silver/tables/adempiere__asp_module.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__asp_module-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
