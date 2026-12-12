---
title: "TR-324 ADEMPIERE__CM_CONTAINER"
order: 723
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.f33256
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-324 ADEMPIERE__CM_CONTAINER

How `silver_ADEMPIERE.CM_CONTAINER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-324 |
| Input | `bronze_idem_ADEMPIERE.CM_CONTAINER` (from [ADEMPIERE.CM_CONTAINER](../../source/data-model/cm/cm_container.md)) |
| Output | `silver_ADEMPIERE.CM_CONTAINER` — [model page](../../target/silver/tables/adempiere__cm_container.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_CONTAINER`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_CONTAINER_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_CONTAINER_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISINDEXED` = computed as `CASE "ISINDEXED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSECURE` = computed as `CASE "ISSECURE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `CM_CONTAINER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `CM_WEBPROJECT_ID`, `CM_TEMPLATE_ID` and 20 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1718 | `silver_ADEMPIERE.CM_CONTAINER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CM_CONTAINER_ID`, `CM_WEBPROJECT_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISINDEXED`, `ISSECURE`, `ISSUMMARY`, `ISVALID`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2562 | `silver_ADEMPIERE.CM_CONTAINER` has one row per `CM_CONTAINER_ID`. | unique: not run |
| CON-4185 | `ADEMPIERE__CM_CONTAINER`.`CM_CONTAINERLINK_ID` references ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID". | relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID": not run |
| CON-4186 | `ADEMPIERE__CM_CONTAINER`.`CM_TEMPLATE_ID` references ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID". | relationships → ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID": not run |
| CON-4187 | `ADEMPIERE__CM_CONTAINER`.`CM_WEBPROJECT_ID` references ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID". | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_CONTAINER_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_CONTAINER` — [model page](../../target/silver/tables/adempiere__cm_container.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_container-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
