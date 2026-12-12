---
title: "TR-836 ADEMPIERE__WS_WEBSERVICETYPE"
order: 1235
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.25a3c7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-836 ADEMPIERE__WS_WEBSERVICETYPE

How `silver_ADEMPIERE.WS_WEBSERVICETYPE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-836 |
| Input | `bronze_idem_ADEMPIERE.WS_WEBSERVICETYPE` (from [ADEMPIERE.WS_WEBSERVICETYPE](../../source/data-model/ws/ws_webservicetype.md)) |
| Output | `silver_ADEMPIERE.WS_WEBSERVICETYPE` — [model page](../../target/silver/tables/adempiere__ws_webservicetype.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.WS_WEBSERVICETYPE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `WS_WEBSERVICETYPE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `WS_WEBSERVICETYPE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TABLE_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE`, `WS_WEBSERVICE_ID` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2227 | `silver_ADEMPIERE.WS_WEBSERVICETYPE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NAME`, `UPDATED`, `UPDATEDBY`, `VALUE`, `WS_WEBSERVICEMETHOD_ID`, `WS_WEBSERVICETYPE_ID`, `WS_WEBSERVICE_ID` never NULL. | not_null (12 columns): not run 12 |
| CON-3070 | `silver_ADEMPIERE.WS_WEBSERVICETYPE` has one row per `WS_WEBSERVICETYPE_ID`. | unique: not run |
| CON-6450 | `ADEMPIERE__WS_WEBSERVICETYPE`.`AD_TABLE_ID` references ADEMPIERE__AD_TABLE."AD_TABLE_ID". | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID": not run |
| CON-6451 | `ADEMPIERE__WS_WEBSERVICETYPE`.`WS_WEBSERVICEMETHOD_ID` references ADEMPIERE__WS_WEBSERVICEMETHOD."WS_WEBSERVICEMETHOD_ID". | relationships → ADEMPIERE__WS_WEBSERVICEMETHOD."WS_WEBSERVICEMETHOD_ID": not run |
| CON-6452 | `ADEMPIERE__WS_WEBSERVICETYPE`.`WS_WEBSERVICE_ID` references ADEMPIERE__WS_WEBSERVICE."WS_WEBSERVICE_ID". | relationships → ADEMPIERE__WS_WEBSERVICE."WS_WEBSERVICE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each WS_WEBSERVICETYPE_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.WS_WEBSERVICETYPE` — [model page](../../target/silver/tables/adempiere__ws_webservicetype.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ws_webservicetype-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
