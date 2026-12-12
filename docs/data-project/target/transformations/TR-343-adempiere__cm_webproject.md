---
title: "TR-343 ADEMPIERE__CM_WEBPROJECT"
order: 742
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.6dc298
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-343 ADEMPIERE__CM_WEBPROJECT

How `silver_ADEMPIERE.CM_WEBPROJECT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-343 |
| Input | `bronze_idem_ADEMPIERE.CM_WEBPROJECT` (from [ADEMPIERE.CM_WEBPROJECT](../../source/data-model/cm/cm_webproject.md)) |
| Output | `silver_ADEMPIERE.CM_WEBPROJECT` — [model page](../../target/silver/tables/adempiere__cm_webproject.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.CM_WEBPROJECT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `CM_WEBPROJECT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `CM_WEBPROJECT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `CM_WEBPROJECT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `NAME`, `DESCRIPTION`, `HELP`, `META_COPYRIGHT`, `META_PUBLISHER` and 8 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1737 | `silver_ADEMPIERE.CM_WEBPROJECT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `AD_TREECMC_ID`, `AD_TREECMM_ID`, `AD_TREECMS_ID`, `AD_TREECMT_ID`, `CM_WEBPROJECT_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `META_AUTHOR`, `META_CONTENT`, `META_COPYRIGHT`, `META_PUBLISHER`, `META_ROBOTSTAG`, `NAME`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (18 columns): not run 18 |
| CON-2581 | `silver_ADEMPIERE.CM_WEBPROJECT` has one row per `CM_WEBPROJECT_ID`. | unique: not run |
| CON-4219 | `ADEMPIERE__CM_WEBPROJECT`.`AD_TREECMC_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-4220 | `ADEMPIERE__CM_WEBPROJECT`.`AD_TREECMM_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-4221 | `ADEMPIERE__CM_WEBPROJECT`.`AD_TREECMS_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |
| CON-4222 | `ADEMPIERE__CM_WEBPROJECT`.`AD_TREECMT_ID` references ADEMPIERE__AD_TREE."AD_TREE_ID". | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each CM_WEBPROJECT_ID; rows deleted in the source (tombstones).
- 23 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.CM_WEBPROJECT` — [model page](../../target/silver/tables/adempiere__cm_webproject.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__cm_webproject-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
