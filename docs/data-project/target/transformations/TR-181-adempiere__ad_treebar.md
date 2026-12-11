---
title: "TR-181 ADEMPIERE__AD_TREEBAR"
order: 580
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.cc19c3
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-181 ADEMPIERE__AD_TREEBAR

|  |  |
|---|---|
| ID | TR-181 |
| Input | `bronze_idem_ADEMPIERE.AD_TREEBAR` (from [ADEMPIERE.AD_TREEBAR](../../source/tables/adempiere.ad_treebar.md)) |
| Output | `silver_ADEMPIERE.AD_TREEBAR` — [model page](../../target/silver/tables/adempiere__ad_treebar.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TREEBAR`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TREE_ID`, `AD_USER_ID`, `NODE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TREE_ID`, `AD_USER_ID`, `NODE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISFAVOURITE` = computed as `CASE "ISFAVOURITE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_TREE_ID`, `AD_USER_ID`, `NODE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `AD_TREEBAR_UU`, `LOGINOPENSEQNO`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1034 | `silver_ADEMPIERE.AD_TREEBAR`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TREE_ID`, `AD_USER_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISFAVOURITE`, `NODE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-1879 | `silver_ADEMPIERE.AD_TREEBAR` has one row per `AD_TREE_ID`, `AD_USER_ID`, `NODE_ID`. | unique combination (AD_TREE_ID, AD_USER_ID, NODE_ID): not run |
| CON-3163 | `ADEMPIERE__AD_TREEBAR`.`AD_TREE_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-3164 | `ADEMPIERE__AD_TREEBAR`.`AD_USER_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TREE_ID, AD_USER_ID, NODE_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_TREEBAR` — [model page](../../target/silver/tables/adempiere__ad_treebar.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_treebar-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
