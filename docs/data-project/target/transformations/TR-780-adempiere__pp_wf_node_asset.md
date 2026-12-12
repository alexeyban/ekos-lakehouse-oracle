---
title: "TR-780 ADEMPIERE__PP_WF_NODE_ASSET"
order: 1179
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2a66d2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-780 ADEMPIERE__PP_WF_NODE_ASSET

How `silver_ADEMPIERE.PP_WF_NODE_ASSET` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-780 |
| Input | `bronze_idem_ADEMPIERE.PP_WF_NODE_ASSET` (from [ADEMPIERE.PP_WF_NODE_ASSET](../../source/data-model/pp/pp_wf_node_asset.md)) |
| Output | `silver_ADEMPIERE.PP_WF_NODE_ASSET` — [model page](../../target/silver/tables/adempiere__pp_wf_node_asset.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_WF_NODE_ASSET`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `PP_WF_NODE_ASSET_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `PP_WF_NODE_ASSET_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `PP_WF_NODE_ASSET_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_WF_NODE_ID`, `A_ASSET_ID`, `SEQNO`, `PP_WF_NODE_ASSET_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2171 | `silver_ADEMPIERE.PP_WF_NODE_ASSET`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_WF_NODE_ID`, `A_ASSET_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `PP_WF_NODE_ASSET_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-3014 | `silver_ADEMPIERE.PP_WF_NODE_ASSET` has one row per `PP_WF_NODE_ASSET_ID`. | unique: not run |
| CON-6276 | `ADEMPIERE__PP_WF_NODE_ASSET`.`AD_WF_NODE_ID` references ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID". | relationships → ADEMPIERE__AD_WF_NODE."AD_WF_NODE_ID": not run |
| CON-6277 | `ADEMPIERE__PP_WF_NODE_ASSET`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each PP_WF_NODE_ASSET_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PP_WF_NODE_ASSET` — [model page](../../target/silver/tables/adempiere__pp_wf_node_asset.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_wf_node_asset-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
