---
title: "TR-832 ADEMPIERE__WS_WEBSERVICE"
order: 1231
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.856f55
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-832 ADEMPIERE__WS_WEBSERVICE

|  |  |
|---|---|
| ID | TR-832 |
| Input | `bronze_idem_ADEMPIERE.WS_WEBSERVICE` (from [ADEMPIERE.WS_WEBSERVICE](../../source/tables/adempiere.ws_webservice.md)) |
| Output | `silver_ADEMPIERE.WS_WEBSERVICE` — [model page](../../target/silver/tables/adempiere__ws_webservice.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.WS_WEBSERVICE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `WS_WEBSERVICE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `WS_WEBSERVICE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE`, `WS_WEBSERVICE_ID`, `WS_WEBSERVICE_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1682 | `silver_ADEMPIERE.WS_WEBSERVICE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE`, `WS_WEBSERVICE_ID` never NULL. | not_null (10 columns): not run 10 |
| CON-2525 | `silver_ADEMPIERE.WS_WEBSERVICE` has one row per `WS_WEBSERVICE_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each WS_WEBSERVICE_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.WS_WEBSERVICE` — [model page](../../target/silver/tables/adempiere__ws_webservice.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ws_webservice-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
