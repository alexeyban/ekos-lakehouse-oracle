---
title: "TR-831 ADEMPIERE__U_WEB_PROPERTIES"
order: 1230
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.233e16
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-831 ADEMPIERE__U_WEB_PROPERTIES

How `silver_ADEMPIERE.U_WEB_PROPERTIES` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-831 |
| Input | `bronze_idem_ADEMPIERE.U_WEB_PROPERTIES` (from [ADEMPIERE.U_WEB_PROPERTIES](../../source/data-model/u/u_web_properties.md)) |
| Output | `silver_ADEMPIERE.U_WEB_PROPERTIES` — [model page](../../target/silver/tables/adempiere__u_web_properties.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.U_WEB_PROPERTIES`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `U_WEB_PROPERTIES_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `U_WEB_PROPERTIES_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `U_WEB_PROPERTIES_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `U_KEY`, `U_VALUE`, `U_WEB_PROPERTIES_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2222 | `silver_ADEMPIERE.U_WEB_PROPERTIES`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `UPDATED`, `UPDATEDBY`, `U_KEY`, `U_VALUE`, `U_WEB_PROPERTIES_ID` never NULL. | not_null (10 columns): not run 10 |
| CON-3065 | `silver_ADEMPIERE.U_WEB_PROPERTIES` has one row per `U_WEB_PROPERTIES_ID`. | unique: not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each U_WEB_PROPERTIES_ID; rows deleted in the source (tombstones).
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.U_WEB_PROPERTIES` — [model page](../../target/silver/tables/adempiere__u_web_properties.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__u_web_properties-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
