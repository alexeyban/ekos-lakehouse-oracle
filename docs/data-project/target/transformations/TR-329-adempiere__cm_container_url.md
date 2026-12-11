---
title: "TR-329 ADEMPIERE__CM_CONTAINER_URL"
order: 728
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.72f7bc
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-329 ADEMPIERE__CM_CONTAINER_URL

|  |  |
|---|---|
| ID | TR-329 |
| Input | `bronze_idem_ADEMPIERE.CM_CONTAINER_URL` (from [ADEMPIERE.CM_CONTAINER_URL](../../source/tables/adempiere.cm_container_url.md)) |
| Output | `silver_ADEMPIERE.CM_CONTAINER_URL` — [model page](../../target/silver/tables/adempiere__cm_container_url.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_CONTAINER_URL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_CONTAINER_URL_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_CONTAINER_URL_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CM_CONTAINER_URL_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `CM_CONTAINER_ID`, `CHECKED`, `STATUS`, `LAST_RESULT`, `CM_CONTAINER_URL_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1182 | `silver_ADEMPIERE.CM_CONTAINER_URL`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CHECKED`, `CM_CONTAINER_ID`, `CM_CONTAINER_URL_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `LAST_RESULT`, `STATUS`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2026 | `silver_ADEMPIERE.CM_CONTAINER_URL` has one row per `CM_CONTAINER_URL_ID`. | unique: not run |
| CON-3654 | `ADEMPIERE__CM_CONTAINER_URL`.`CM_CONTAINER_ID` references ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID". | relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_CONTAINER_URL_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_CONTAINER_URL` — [model page](../../target/silver/tables/adempiere__cm_container_url.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__cm_container_url-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
