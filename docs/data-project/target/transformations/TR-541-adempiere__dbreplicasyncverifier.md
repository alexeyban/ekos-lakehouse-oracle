---
title: "TR-541 ADEMPIERE__DBREPLICASYNCVERIFIER"
order: 940
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.7515d5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-541 ADEMPIERE__DBREPLICASYNCVERIFIER

How `silver_ADEMPIERE.DBREPLICASYNCVERIFIER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-541 |
| Input | `bronze_idem_ADEMPIERE.DBREPLICASYNCVERIFIER` (from [ADEMPIERE.DBREPLICASYNCVERIFIER](../../source/data-model/other/dbreplicasyncverifier.md)) |
| Output | `silver_ADEMPIERE.DBREPLICASYNCVERIFIER` — [model page](../../target/silver/tables/adempiere__dbreplicasyncverifier.md) |
| Type | pass-through |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.DBREPLICASYNCVERIFIER`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
5. (result) Pass through `LASTUPDATE`.

## Business rules and constraints

_None._

## Error handling

- No row is dropped by a filter.
- No tests.

## Outputs

- `silver_ADEMPIERE.DBREPLICASYNCVERIFIER` — [model page](../../target/silver/tables/adempiere__dbreplicasyncverifier.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__dbreplicasyncverifier-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
