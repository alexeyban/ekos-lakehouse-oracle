---
title: "TR-273 ADEMPIERE__A_ASSET_PRODUCT"
order: 672
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.fc95ab
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-273 ADEMPIERE__A_ASSET_PRODUCT

How `silver_ADEMPIERE.A_ASSET_PRODUCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-273 |
| Input | `bronze_idem_ADEMPIERE.A_ASSET_PRODUCT` (from [ADEMPIERE.A_ASSET_PRODUCT](../../source/data-model/a/a_asset_product.md)) |
| Output | `silver_ADEMPIERE.A_ASSET_PRODUCT` — [model page](../../target/silver/tables/adempiere__a_asset_product.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.A_ASSET_PRODUCT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `A_ASSET_PRODUCT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `A_ASSET_PRODUCT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `A_ASSET_PRODUCT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `A_ASSET_ID`, `M_PRODUCT_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_LOCATOR_ID`, `DESCRIPTION` and 2 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1667 | `silver_ADEMPIERE.A_ASSET_PRODUCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `A_ASSET_ID`, `A_ASSET_PRODUCT_ID`, `A_QTY_CURRENT`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_ATTRIBUTESETINSTANCE_ID`, `M_PRODUCT_ID`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (12 columns): not run 12 |
| CON-2512 | `silver_ADEMPIERE.A_ASSET_PRODUCT` has one row per `A_ASSET_PRODUCT_ID`. | unique: not run |
| CON-4074 | `ADEMPIERE__A_ASSET_PRODUCT`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-4075 | `ADEMPIERE__A_ASSET_PRODUCT`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4076 | `ADEMPIERE__A_ASSET_PRODUCT`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-4077 | `ADEMPIERE__A_ASSET_PRODUCT`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each A_ASSET_PRODUCT_ID; rows deleted in the source (tombstones).
- 17 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.A_ASSET_PRODUCT` — [model page](../../target/silver/tables/adempiere__a_asset_product.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__a_asset_product-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
