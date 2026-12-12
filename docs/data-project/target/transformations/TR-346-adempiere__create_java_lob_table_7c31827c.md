---
title: "TR-346 ADEMPIERE__CREATE_JAVA_LOB_TABLE_7c31827c"
order: 745
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2d3959
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-346 ADEMPIERE__CREATE_JAVA_LOB_TABLE_7c31827c

How `silver_ADEMPIERE.CREATE_JAVA_LOB_TABLE_5f05e67e` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-346 |
| Input | `bronze_idem_ADEMPIERE.CREATE_JAVA_LOB_TABLE_5f05e67e` |
| Output | `silver_ADEMPIERE.CREATE_JAVA_LOB_TABLE_5f05e67e` — [model page](../../target/silver/tables/adempiere__create_java_lob_table_7c31827c.md) |
| Type | pass-through |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CREATE_JAVA_LOB_TABLE_5f05e67e`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
5. (result) Pass through `NAME`, `LOB`, `LOADTIME`.

## Business rules and constraints

_None._

## Error handling

- No row is dropped by a filter.
- No tests.

## Outputs

- `silver_ADEMPIERE.CREATE_JAVA_LOB_TABLE_5f05e67e` — [model page](../../target/silver/tables/adempiere__create_java_lob_table_7c31827c.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__create_java_lob_table_7c31827c-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
