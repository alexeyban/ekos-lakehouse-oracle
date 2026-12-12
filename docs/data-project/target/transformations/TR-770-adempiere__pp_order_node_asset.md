---
title: "TR-770 ADEMPIERE__PP_ORDER_NODE_ASSET"
order: 1169
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.22bc30
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-770 ADEMPIERE__PP_ORDER_NODE_ASSET

How `silver_ADEMPIERE.PP_ORDER_NODE_ASSET` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-770 |
| Input | `bronze_idem_ADEMPIERE.PP_ORDER_NODE_ASSET` (from [ADEMPIERE.PP_ORDER_NODE_ASSET](../../source/data-model/pp/pp_order_node_asset.md)) |
| Output | `silver_ADEMPIERE.PP_ORDER_NODE_ASSET` — [model page](../../target/silver/tables/adempiere__pp_order_node_asset.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_ORDER_NODE_ASSET`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_ORDER_NODE_ASSET_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_ORDER_NODE_ASSET_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_ID`, `CREATED`, `CREATEDBY`, `PP_ORDER_ID`, `PP_ORDER_NODE_ASSET_ID`, `PP_ORDER_NODE_ID`, `PP_ORDER_WORKFLOW_ID`, `UPDATED`, `UPDATEDBY`, `PP_ORDER_NODE_ASSET_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2161 | `silver_ADEMPIERE.PP_ORDER_NODE_ASSET`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PP_ORDER_ID`, `PP_ORDER_NODE_ASSET_ID`, `PP_ORDER_NODE_ID`, `PP_ORDER_WORKFLOW_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-3004 | `silver_ADEMPIERE.PP_ORDER_NODE_ASSET` has one row per `PP_ORDER_NODE_ASSET_ID`. | unique: not run |
| CON-6235 | `ADEMPIERE__PP_ORDER_NODE_ASSET`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-6236 | `ADEMPIERE__PP_ORDER_NODE_ASSET`.`PP_ORDER_ID` references ADEMPIERE__PP_ORDER."PP_ORDER_ID". | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID": not run |
| CON-6237 | `ADEMPIERE__PP_ORDER_NODE_ASSET`.`PP_ORDER_NODE_ID` references ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID". | relationships → ADEMPIERE__PP_ORDER_NODE."PP_ORDER_NODE_ID": not run |
| CON-6238 | `ADEMPIERE__PP_ORDER_NODE_ASSET`.`PP_ORDER_WORKFLOW_ID` references ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID". | relationships → ADEMPIERE__PP_ORDER_WORKFLOW."PP_ORDER_WORKFLOW_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_ORDER_NODE_ASSET_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PP_ORDER_NODE_ASSET` — [model page](../../target/silver/tables/adempiere__pp_order_node_asset.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_order_node_asset-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
