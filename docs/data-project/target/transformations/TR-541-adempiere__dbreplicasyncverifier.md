---
title: "TR-541 ADEMPIERE__DBREPLICASYNCVERIFIER"
order: 940
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.6f4e50
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-541 ADEMPIERE__DBREPLICASYNCVERIFIER

|  |  |
|---|---|
| ID | TR-541 |
| Input | `bronze_idem_ADEMPIERE.DBREPLICASYNCVERIFIER` (from [ADEMPIERE.DBREPLICASYNCVERIFIER](../../source/tables/adempiere.dbreplicasyncverifier.md)) |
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

## Why

<!-- ekos:manual id="tr-adempiere__dbreplicasyncverifier-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
