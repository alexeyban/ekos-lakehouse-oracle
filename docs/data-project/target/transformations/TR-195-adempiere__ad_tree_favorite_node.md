---
title: "TR-195 ADEMPIERE__AD_TREE_FAVORITE_NODE"
order: 594
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.e0097d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-195 ADEMPIERE__AD_TREE_FAVORITE_NODE

How `silver_ADEMPIERE.AD_TREE_FAVORITE_NODE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-195 |
| Input | `bronze_idem_ADEMPIERE.AD_TREE_FAVORITE_NODE` (from [ADEMPIERE.AD_TREE_FAVORITE_NODE](../../source/data-model/ad/ad_tree_favorite_node.md)) |
| Output | `silver_ADEMPIERE.AD_TREE_FAVORITE_NODE` — [model page](../../target/silver/tables/adempiere__ad_tree_favorite_node.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TREE_FAVORITE_NODE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISCOLLAPSIBLE` = computed as `CASE "ISCOLLAPSIBLE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISSUMMARY` = computed as `CASE "ISSUMMARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISFAVOURITE` = computed as `CASE "ISFAVOURITE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
9. (result) Pass through `AD_CLIENT_ID`, `AD_MENU_ID`, `AD_ORG_ID`, `AD_TREE_FAVORITE_ID`, `AD_TREE_FAVORITE_NODE_ID`, `AD_TREE_FAVORITE_NODE_UU`, `CREATED`, `CREATEDBY`, `NAME`, `PARENT_ID`, `SEQNO`, `UPDATED` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1589 | `silver_ADEMPIERE.AD_TREE_FAVORITE_NODE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TREE_FAVORITE_ID`, `AD_TREE_FAVORITE_NODE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISCOLLAPSIBLE`, `ISFAVOURITE`, `ISSUMMARY`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2434 | `silver_ADEMPIERE.AD_TREE_FAVORITE_NODE` has one row per `AD_TREE_FAVORITE_NODE_ID`. | unique: not run |
| CON-3719 | `ADEMPIERE__AD_TREE_FAVORITE_NODE`.`AD_MENU_ID` references ADEMPIERE__AD_MENU."AD_MENU_ID". | relationships → ADEMPIERE__AD_MENU."AD_MENU_ID": not run |
| CON-3720 | `ADEMPIERE__AD_TREE_FAVORITE_NODE`.`AD_TREE_FAVORITE_ID` references ADEMPIERE__AD_TREE_FAVORITE."AD_TREE_FAVORITE_ID". | relationships → ADEMPIERE__AD_TREE_FAVORITE."AD_TREE_FAVORITE_ID": not run |
| CON-3721 | `ADEMPIERE__AD_TREE_FAVORITE_NODE`.`PARENT_ID` references ADEMPIERE__AD_TREE_FAVORITE_NODE."AD_TREE_FAVORITE_NODE_ID". | relationships → ADEMPIERE__AD_TREE_FAVORITE_NODE."AD_TREE_FAVORITE_NODE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_TREE_FAVORITE_NODE` — [model page](../../target/silver/tables/adempiere__ad_tree_favorite_node.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_tree_favorite_node-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
