---
title: "TR-326 ADEMPIERE__CM_CONTAINER_ELEMENT"
order: 725
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.35ea56
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-326 ADEMPIERE__CM_CONTAINER_ELEMENT

How `silver_ADEMPIERE.CM_CONTAINER_ELEMENT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-326 |
| Input | `bronze_idem_ADEMPIERE.CM_CONTAINER_ELEMENT` (from [ADEMPIERE.CM_CONTAINER_ELEMENT](../../source/data-model/cm/cm_container_element.md)) |
| Output | `silver_ADEMPIERE.CM_CONTAINER_ELEMENT` — [model page](../../target/silver/tables/adempiere__cm_container_element.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_CONTAINER_ELEMENT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_CONTAINER_ELEMENT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_CONTAINER_ELEMENT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CM_CONTAINER_ELEMENT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `CM_CONTAINER_ID`, `CONTENTHTML` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1720 | `silver_ADEMPIERE.CM_CONTAINER_ELEMENT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CM_CONTAINER_ELEMENT_ID`, `CM_CONTAINER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISVALID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2564 | `silver_ADEMPIERE.CM_CONTAINER_ELEMENT` has one row per `CM_CONTAINER_ELEMENT_ID`. | unique: not run |
| CON-4190 | `ADEMPIERE__CM_CONTAINER_ELEMENT`.`CM_CONTAINER_ID` references ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID". | relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_CONTAINER_ELEMENT_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_CONTAINER_ELEMENT` — [model page](../../target/silver/tables/adempiere__cm_container_element.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_container_element-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
