---
title: "TR-330 ADEMPIERE__CM_CSTAGE"
order: 729
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.aaa2e4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-330 ADEMPIERE__CM_CSTAGE

How `silver_ADEMPIERE.CM_CSTAGE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-330 |
| Input | `bronze_idem_ADEMPIERE.CM_CSTAGE` (from [ADEMPIERE.CM_CSTAGE](../../source/data-model/cm/cm_cstage.md)) |
| Output | `silver_ADEMPIERE.CM_CSTAGE` — [model page](../../target/silver/tables/adempiere__cm_cstage.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_CSTAGE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_CSTAGE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_CSTAGE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISINDEXED` = computed as `CASE "ISINDEXED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSECURE` = computed as `CASE "ISSECURE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `CM_CSTAGE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `CM_WEBPROJECT_ID`, `CM_TEMPLATE_ID` and 22 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1724 | `silver_ADEMPIERE.CM_CSTAGE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CM_CSTAGE_ID`, `CM_WEBPROJECT_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISINDEXED`, `ISMODIFIED`, `ISSECURE`, `ISSUMMARY`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (14 columns): not run 14 |
| CON-2568 | `silver_ADEMPIERE.CM_CSTAGE` has one row per `CM_CSTAGE_ID`. | unique: not run |
| CON-4196 | `ADEMPIERE__CM_CSTAGE`.`CM_CSTAGELINK_ID` references ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID". | relationships → ADEMPIERE__CM_CSTAGE."CM_CSTAGE_ID": not run |
| CON-4197 | `ADEMPIERE__CM_CSTAGE`.`CM_TEMPLATE_ID` references ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID". | relationships → ADEMPIERE__CM_TEMPLATE."CM_TEMPLATE_ID": not run |
| CON-4198 | `ADEMPIERE__CM_CSTAGE`.`CM_WEBPROJECT_ID` references ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID". | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_CSTAGE_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_CSTAGE` — [model page](../../target/silver/tables/adempiere__cm_cstage.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_cstage-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
