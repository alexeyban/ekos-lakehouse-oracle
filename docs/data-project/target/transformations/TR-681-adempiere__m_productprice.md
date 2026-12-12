---
title: "TR-681 ADEMPIERE__M_PRODUCTPRICE"
order: 1080
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.8a8fa4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-681 ADEMPIERE__M_PRODUCTPRICE

How `silver_ADEMPIERE.M_PRODUCTPRICE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-681 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCTPRICE` (from [ADEMPIERE.M_PRODUCTPRICE](../../source/data-model/m/m_productprice.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCTPRICE` — [model page](../../target/silver/tables/adempiere__m_productprice.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCTPRICE`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_PRODUCTPRICE_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_PRODUCTPRICE_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_PRICELIST_VERSION_ID`, `M_PRODUCT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `PRICELIST`, `PRICESTD`, `PRICELIMIT`, `M_PRODUCTPRICE_UU` and 1 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2072 | `silver_ADEMPIERE.M_PRODUCTPRICE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `ISACTIVE`, `M_PRICELIST_VERSION_ID`, `M_PRODUCTPRICE_ID`, `M_PRODUCT_ID`, `PRICELIMIT`, `PRICELIST`, `PRICESTD`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (13 columns): not run 13 |
| CON-2915 | `silver_ADEMPIERE.M_PRODUCTPRICE` has one row per `M_PRODUCTPRICE_ID`. | unique: not run |
| CON-5796 | `ADEMPIERE__M_PRODUCTPRICE`.`M_PRICELIST_VERSION_ID` references ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID". | relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID": not run |
| CON-5797 | `ADEMPIERE__M_PRODUCTPRICE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_PRODUCTPRICE_ID; rows deleted in the source (tombstones).
- 16 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.

## Outputs

- `silver_ADEMPIERE.M_PRODUCTPRICE` — [model page](../../target/silver/tables/adempiere__m_productprice.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_productprice-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
