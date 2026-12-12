---
title: "TR-778 ADEMPIERE__PP_PRODUCT_BOM_TRL"
order: 1177
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.2cac6e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-778 ADEMPIERE__PP_PRODUCT_BOM_TRL

How `silver_ADEMPIERE.PP_PRODUCT_BOM_TRL` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-778 |
| Input | `bronze_idem_ADEMPIERE.PP_PRODUCT_BOM_TRL` (from [ADEMPIERE.PP_PRODUCT_BOM_TRL](../../source/data-model/pp/pp_product_bom_trl.md)) |
| Output | `silver_ADEMPIERE.PP_PRODUCT_BOM_TRL` — [model page](../../target/silver/tables/adempiere__pp_product_bom_trl.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.PP_PRODUCT_BOM_TRL`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `AD_LANGUAGE`, `PP_PRODUCT_BOM_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `AD_LANGUAGE`, `PP_PRODUCT_BOM_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISTRANSLATED` = computed as `CASE "ISTRANSLATED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `DESCRIPTION`, `HELP`, `NAME`, `PP_PRODUCT_BOM_ID`, `UPDATED`, `UPDATEDBY`, `PP_PRODUCT_BOM_TRL_UU`.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2169 | `silver_ADEMPIERE.PP_PRODUCT_BOM_TRL`: `AD_CLIENT_ID`, `AD_LANGUAGE`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISTRANSLATED`, `NAME`, `PP_PRODUCT_BOM_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (11 columns): not run 11 |
| CON-3012 | `silver_ADEMPIERE.PP_PRODUCT_BOM_TRL` has one row per `AD_LANGUAGE`, `PP_PRODUCT_BOM_ID`. | unique combination (AD_LANGUAGE, PP_PRODUCT_BOM_ID): not run |
| CON-6267 | `ADEMPIERE__PP_PRODUCT_BOM_TRL`.`AD_LANGUAGE` references ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE". | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE": not run |
| CON-6268 | `ADEMPIERE__PP_PRODUCT_BOM_TRL`.`PP_PRODUCT_BOM_ID` references ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID". | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each AD_LANGUAGE, PP_PRODUCT_BOM_ID; rows deleted in the source (tombstones).
- 14 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.PP_PRODUCT_BOM_TRL` — [model page](../../target/silver/tables/adempiere__pp_product_bom_trl.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__pp_product_bom_trl-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
