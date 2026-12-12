---
title: "TR-589 ADEMPIERE__JAVA_CLASS_MD5_TABLE_e0ebfb63"
order: 988
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.778cb5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-589 ADEMPIERE__JAVA_CLASS_MD5_TABLE_e0ebfb63

How `silver_ADEMPIERE.JAVA_CLASS_MD5_TABLE_5138513d` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-589 |
| Input | `bronze_idem_ADEMPIERE.JAVA_CLASS_MD5_TABLE_5138513d` |
| Output | `silver_ADEMPIERE.JAVA_CLASS_MD5_TABLE_5138513d` — [model page](../../target/silver/tables/adempiere__java_class_md5_table_e0ebfb63.md) |
| Type | pass-through |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.JAVA_CLASS_MD5_TABLE_5138513d`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
5. (result) Pass through `NAME`, `MD5`.

## Business rules and constraints

_None._

## Error handling

- No row is dropped by a filter.
- No tests.

## Outputs

- `silver_ADEMPIERE.JAVA_CLASS_MD5_TABLE_5138513d` — [model page](../../target/silver/tables/adempiere__java_class_md5_table_e0ebfb63.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__java_class_md5_table_e0ebfb63-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
