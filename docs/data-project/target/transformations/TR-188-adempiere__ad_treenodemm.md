---
title: "TR-188 ADEMPIERE__AD_TREENODEMM"
order: 587
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.5d4058
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-188 ADEMPIERE__AD_TREENODEMM

|  |  |
|---|---|
| ID | TR-188 |
| Input | `bronze_idem_ADEMPIERE.AD_TREENODEMM` (from [ADEMPIERE.AD_TREENODEMM](../../source/tables/adempiere.ad_treenodemm.md)) |
| Output | `silver_ADEMPIERE.AD_TREENODEMM` — [model page](../../target/silver/tables/adempiere__ad_treenodemm.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TREENODEMM`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `AD_TREE_ID`, `NODE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `PARENT_ID`, `SEQNO`, `AD_TREENODEMM_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1041 | `silver_ADEMPIERE.AD_TREENODEMM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TREE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NODE_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (9 columns): not run 9 |
| CON-1886 | `silver_ADEMPIERE.AD_TREENODEMM` has one row per `AD_TREE_ID`, `NODE_ID`. | unique combination (AD_TREE_ID, NODE_ID): not run |
| CON-3171 | `ADEMPIERE__AD_TREENODEMM`.`AD_TREE_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 11 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_TREENODEMM` — [model page](../../target/silver/tables/adempiere__ad_treenodemm.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__ad_treenodemm-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
