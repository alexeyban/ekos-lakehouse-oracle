---
title: "TR-337 ADEMPIERE__CM_MEDIA_SERVER"
order: 736
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.86150e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-337 ADEMPIERE__CM_MEDIA_SERVER

How `silver_ADEMPIERE.CM_MEDIA_SERVER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-337 |
| Input | `bronze_idem_ADEMPIERE.CM_MEDIA_SERVER` (from [ADEMPIERE.CM_MEDIA_SERVER](../../source/data-model/cm/cm_media_server.md)) |
| Output | `silver_ADEMPIERE.CM_MEDIA_SERVER` — [model page](../../target/silver/tables/adempiere__cm_media_server.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_MEDIA_SERVER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_MEDIA_SERVER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_MEDIA_SERVER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISPASSIVE` = computed as `CASE "ISPASSIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `CM_MEDIA_SERVER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `CM_WEBPROJECT_ID`, `URL` and 5 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1731 | `silver_ADEMPIERE.CM_MEDIA_SERVER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CM_MEDIA_SERVER_ID`, `CM_WEBPROJECT_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISPASSIVE`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2575 | `silver_ADEMPIERE.CM_MEDIA_SERVER` has one row per `CM_MEDIA_SERVER_ID`. | unique: not run |
| CON-4210 | `ADEMPIERE__CM_MEDIA_SERVER`.`CM_WEBPROJECT_ID` references ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID". | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_MEDIA_SERVER_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_MEDIA_SERVER` — [model page](../../target/silver/tables/adempiere__cm_media_server.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_media_server-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
