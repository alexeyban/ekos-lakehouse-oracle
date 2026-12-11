---
title: "TR-685 ADEMPIERE__M_PRODUCT_CATEGORY"
order: 1084
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.9e4ae8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-685 ADEMPIERE__M_PRODUCT_CATEGORY

|  |  |
|---|---|
| ID | TR-685 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCT_CATEGORY` (from [ADEMPIERE.M_PRODUCT_CATEGORY](../../source/tables/adempiere.m_product_category.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCT_CATEGORY` — [model page](../../target/silver/tables/adempiere__m_product_category.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCT_CATEGORY`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRODUCT_CATEGORY_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRODUCT_CATEGORY_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISDEFAULT` = computed as `CASE "ISDEFAULT" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
13. (result) Pass through `M_PRODUCT_CATEGORY_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `PLANNEDMARGIN`, `A_ASSET_GROUP_ID` and 4 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-424 | `ADEMPIERE__M_PRODUCT_CATEGORY`.`MMPOLICY`: accepted_values ['F', 'L'] (from application code). | accepted_values ['F', 'L']: not run |
| CON-1535 | `silver_ADEMPIERE.M_PRODUCT_CATEGORY`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `ISDEFAULT`, `ISSELFSERVICE`, `MMPOLICY`, `M_PRODUCT_CATEGORY_ID`, `NAME`, `PLANNEDMARGIN`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (14 columns): not run 14 |
| CON-2378 | `silver_ADEMPIERE.M_PRODUCT_CATEGORY` has one row per `M_PRODUCT_CATEGORY_ID`. | unique: not run |
| CON-5288 | `ADEMPIERE__M_PRODUCT_CATEGORY`.`AD_PRINTCOLOR_ID` references ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID". | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID": not run |
| CON-5289 | `ADEMPIERE__M_PRODUCT_CATEGORY`.`A_ASSET_GROUP_ID` references ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID". | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID": not run |
| CON-5290 | `ADEMPIERE__M_PRODUCT_CATEGORY`.`M_PRODUCT_CATEGORY_PARENT_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRODUCT_CATEGORY_ID; rows deleted in the source (tombstones).
- 18 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_PRODUCT_CATEGORY` — [model page](../../target/silver/tables/adempiere__m_product_category.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_product_category-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
