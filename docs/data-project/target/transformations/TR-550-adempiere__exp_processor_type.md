---
title: "TR-550 ADEMPIERE__EXP_PROCESSOR_TYPE"
order: 949
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.a7e7fc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-550 ADEMPIERE__EXP_PROCESSOR_TYPE

|  |  |
|---|---|
| ID | TR-550 |
| Input | `bronze_idem_ADEMPIERE.EXP_PROCESSOR_TYPE` (from [ADEMPIERE.EXP_PROCESSOR_TYPE](../../source/tables/adempiere.exp_processor_type.md)) |
| Output | `silver_ADEMPIERE.EXP_PROCESSOR_TYPE` — [model page](../../target/silver/tables/adempiere__exp_processor_type.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.EXP_PROCESSOR_TYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `EXP_PROCESSOR_TYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `EXP_PROCESSOR_TYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `EXP_PROCESSOR_TYPE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `HELP`, `JAVACLASS` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1401 | `silver_ADEMPIERE.EXP_PROCESSOR_TYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `EXP_PROCESSOR_TYPE_ID`, `ISACTIVE`, `JAVACLASS`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (11 columns): not run 11 |
| CON-2245 | `silver_ADEMPIERE.EXP_PROCESSOR_TYPE` has one row per `EXP_PROCESSOR_TYPE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each EXP_PROCESSOR_TYPE_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.EXP_PROCESSOR_TYPE` — [model page](../../target/silver/tables/adempiere__exp_processor_type.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__exp_processor_type-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
