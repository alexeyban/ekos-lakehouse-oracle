---
title: "TR-833 ADEMPIERE__WS_WEBSERVICEFIELDINPUT"
order: 1232
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.53f394
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-833 ADEMPIERE__WS_WEBSERVICEFIELDINPUT

How `silver_ADEMPIERE.WS_WEBSERVICEFIELDINPUT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-833 |
| Input | `bronze_idem_ADEMPIERE.WS_WEBSERVICEFIELDINPUT` (from [ADEMPIERE.WS_WEBSERVICEFIELDINPUT](../../source/data-model/ws/ws_webservicefieldinput.md)) |
| Output | `silver_ADEMPIERE.WS_WEBSERVICEFIELDINPUT` — [model page](../../target/silver/tables/adempiere__ws_webservicefieldinput.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.WS_WEBSERVICEFIELDINPUT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `WS_WEBSERVICEFIELDINPUT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `WS_WEBSERVICEFIELDINPUT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISIDENTIFIER` = computed as `CASE "ISIDENTIFIER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISNULLIDENTIFIER` = computed as `CASE "ISNULLIDENTIFIER" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `AD_CLIENT_ID`, `AD_COLUMN_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `WS_WEBSERVICEFIELDINPUT_ID`, `WS_WEBSERVICETYPE_ID`, `AD_REFERENCE_ID`, `COLUMNNAME`, `IDENTIFIERLOGIC` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2224 | `silver_ADEMPIERE.WS_WEBSERVICEFIELDINPUT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `ISACTIVE`, `UPDATED`, `WS_WEBSERVICEFIELDINPUT_ID`, `WS_WEBSERVICETYPE_ID` never NULL. | not_null (7 columns): not run 7 |
| CON-3067 | `silver_ADEMPIERE.WS_WEBSERVICEFIELDINPUT` has one row per `WS_WEBSERVICEFIELDINPUT_ID`. | unique: not run |
| CON-6443 | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT`.`AD_COLUMN_ID` references ADEMPIERE__AD_COLUMN."AD_COLUMN_ID". | relationships → ADEMPIERE__AD_COLUMN."AD_COLUMN_ID": not run |
| CON-6444 | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT`.`AD_REFERENCE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-6445 | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT`.`AD_REFERENCE_VALUE_ID` references ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID". | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID": not run |
| CON-6446 | `ADEMPIERE__WS_WEBSERVICEFIELDINPUT`.`WS_WEBSERVICETYPE_ID` references ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID". | relationships → ADEMPIERE__WS_WEBSERVICETYPE."WS_WEBSERVICETYPE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each WS_WEBSERVICEFIELDINPUT_ID; rows deleted in the source (tombstones).
- 12 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.WS_WEBSERVICEFIELDINPUT` — [model page](../../target/silver/tables/adempiere__ws_webservicefieldinput.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ws_webservicefieldinput-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
