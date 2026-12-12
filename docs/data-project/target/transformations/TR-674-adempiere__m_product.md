---
title: "TR-674 ADEMPIERE__M_PRODUCT"
order: 1073
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.52083d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-674 ADEMPIERE__M_PRODUCT

How `silver_ADEMPIERE.M_PRODUCT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-674 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCT` (from [ADEMPIERE.M_PRODUCT](../../source/data-model/m/m_product.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCT` — [model page](../../target/silver/tables/adempiere__m_product.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 21 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSUMMARY`, `ISSTOCKED`, `ISPURCHASED`, `ISSOLD`, `ISBOM`, `ISINVOICEPRINTDETAILS`, `ISPICKLISTPRINTDETAILS`, `ISVERIFIED`, `DISCONTINUED`, `PROCESSING`, `ISWEBSTOREFEATURED`, `ISSELFSERVICE`, `ISDROPSHIP`, `ISEXCLUDEAUTODELIVERY`, `ISTOFORMULE`, `ISKANBAN`, `ISMANUFACTURED`, `ISPHANTOM`, `ISOWNBOX`, `ISAUTOPRODUCE`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `M_PRODUCT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `DOCUMENTNOTE`, `HELP` and 39 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2065 | `silver_ADEMPIERE.M_PRODUCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAXCATEGORY_ID`, `C_UOM_ID`, `ISACTIVE`, `ISAUTOPRODUCE`, `ISBOM`, `ISDROPSHIP`, `ISEXCLUDEAUTODELIVERY`, `ISINVOICEPRINTDETAILS`, `ISKANBAN`, `ISMANUFACTURED`, `ISOWNBOX`, `ISPICKLISTPRINTDETAILS`, `ISPURCHASED`, `ISSELFSERVICE`, `ISSOLD`, `ISSTOCKED`, `ISSUMMARY`, `ISVERIFIED`, `ISWEBSTOREFEATURED`, `LOWLEVEL`, `M_PRODUCT_CATEGORY_ID`, `M_PRODUCT_ID`, `NAME`, `PRODUCTTYPE`, `UNITSPERPACK`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (32 columns): not run 32 |
| CON-2908 | `silver_ADEMPIERE.M_PRODUCT` has one row per `M_PRODUCT_ID`. | unique: not run |
| CON-421 | `ADEMPIERE__M_PRODUCT`.`PRODUCTTYPE`: accepted values `A` Asset, `E` Expense type, `I` Item, `O` Online, `R` Resource, `S` Service (from application code). | accepted values `A` Asset, `E` Expense type, `I` Item, `O` Online, `R` Resource, `S` Service: not run |

- **16 foreign key rules** of one kind, like `ADEMPIERE__M_PRODUCT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" on `AD_CLIENT_ID`, `AD_ORG_ID`, `C_REVENUERECOGNITION_ID`, `C_SUBSCRIPTIONTYPE_ID`, `C_TAXCATEGORY_ID`, `C_UOM_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_ATTRIBUTESET_ID`, `M_FREIGHTCATEGORY_ID`, `M_LOCATOR_ID`, `M_PARTTYPE_ID`, `M_PRODUCT_CATEGORY_ID`, `R_MAILTEXT_ID`, `SALESREP_ID`, `S_EXPENSETYPE_ID`, `S_RESOURCE_ID` (CON-5751 to CON-5766; tests: not run 16).

## Error handling

- No row is dropped by a filter.
- 49 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_PRODUCT` — [model page](../../target/silver/tables/adempiere__m_product.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_product-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
