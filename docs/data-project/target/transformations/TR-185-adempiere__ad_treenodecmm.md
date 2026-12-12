---
title: "TR-185 ADEMPIERE__AD_TREENODECMM"
order: 584
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.979fea
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-185 ADEMPIERE__AD_TREENODECMM

How `silver_ADEMPIERE.AD_TREENODECMM` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-185 |
| Input | `bronze_idem_ADEMPIERE.AD_TREENODECMM` (from [ADEMPIERE.AD_TREENODECMM](../../source/data-model/ad/ad_treenodecmm.md)) |
| Output | `silver_ADEMPIERE.AD_TREENODECMM` — [model page](../../target/silver/tables/adempiere__ad_treenodecmm.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.AD_TREENODECMM`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_TREE_ID`, `NODE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_TREE_ID`, `NODE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `AD_TREE_ID`, `NODE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATEDBY`, `UPDATED`, `PARENT_ID`, `SEQNO`, `AD_TREENODECMM_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1579 | `silver_ADEMPIERE.AD_TREENODECMM`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TREE_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `NODE_ID`, `PARENT_ID`, `SEQNO`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-2424 | `silver_ADEMPIERE.AD_TREENODECMM` has one row per `AD_TREE_ID`, `NODE_ID`. | unique combination (AD_TREE_ID, NODE_ID): not run |
| CON-3709 | `ADEMPIERE__AD_TREENODECMM`.`AD_TREE_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_TREE_ID, NODE_ID; rows deleted in the source (tombstones).
- 13 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.AD_TREENODECMM` — [model page](../../target/silver/tables/adempiere__ad_treenodecmm.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__ad_treenodecmm-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
