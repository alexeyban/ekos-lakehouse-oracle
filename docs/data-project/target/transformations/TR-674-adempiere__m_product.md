---
title: "TR-674 ADEMPIERE__M_PRODUCT"
order: 1073
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.4ad127
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-674 ADEMPIERE__M_PRODUCT

|  |  |
|---|---|
| ID | TR-674 |
| Input | `bronze_idem_ADEMPIERE.M_PRODUCT` (from [ADEMPIERE.M_PRODUCT](../../source/tables/adempiere.m_product.md)) |
| Output | `silver_ADEMPIERE.M_PRODUCT` — [model page](../../target/silver/tables/adempiere__m_product.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_PRODUCT`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISSUMMARY` = computed as `CASE "ISSUMMARY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISSTOCKED` = computed as `CASE "ISSTOCKED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `ISPURCHASED` = computed as `CASE "ISPURCHASED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `ISSOLD` = computed as `CASE "ISSOLD" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `ISBOM` = computed as `CASE "ISBOM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISINVOICEPRINTDETAILS` = computed as `CASE "ISINVOICEPRINTDETAILS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) `ISPICKLISTPRINTDETAILS` = computed as `CASE "ISPICKLISTPRINTDETAILS" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
12. (result) `ISVERIFIED` = computed as `CASE "ISVERIFIED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
13. (result) `DISCONTINUED` = computed as `CASE "DISCONTINUED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
14. (result) `PROCESSING` = computed as `CASE "PROCESSING" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
15. (result) `ISWEBSTOREFEATURED` = computed as `CASE "ISWEBSTOREFEATURED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
16. (result) `ISSELFSERVICE` = computed as `CASE "ISSELFSERVICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
17. (result) `ISDROPSHIP` = computed as `CASE "ISDROPSHIP" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
18. (result) `ISEXCLUDEAUTODELIVERY` = computed as `CASE "ISEXCLUDEAUTODELIVERY" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
19. (result) `ISTOFORMULE` = computed as `CASE "ISTOFORMULE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
20. (result) `ISKANBAN` = computed as `CASE "ISKANBAN" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
21. (result) `ISMANUFACTURED` = computed as `CASE "ISMANUFACTURED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
22. (result) `ISPHANTOM` = computed as `CASE "ISPHANTOM" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
23. (result) `ISOWNBOX` = computed as `CASE "ISOWNBOX" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
24. (result) `ISAUTOPRODUCE` = computed as `CASE "ISAUTOPRODUCE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
25. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
26. (result) Pass through `M_PRODUCT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `VALUE`, `NAME`, `DESCRIPTION`, `DOCUMENTNOTE`, `HELP` and 39 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-421 | `ADEMPIERE__M_PRODUCT`.`PRODUCTTYPE`: accepted_values ['A', 'E', 'I', 'O', 'R', 'S'] (from application code). | accepted_values ['A', 'E', 'I', 'O', 'R', 'S']: not run |
| CON-1524 | `silver_ADEMPIERE.M_PRODUCT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_TAXCATEGORY_ID`, `C_UOM_ID`, `ISACTIVE`, `ISAUTOPRODUCE`, `ISBOM`, `ISDROPSHIP`, `ISEXCLUDEAUTODELIVERY`, `ISINVOICEPRINTDETAILS`, `ISKANBAN`, `ISMANUFACTURED`, `ISOWNBOX`, `ISPICKLISTPRINTDETAILS`, `ISPURCHASED`, `ISSELFSERVICE`, `ISSOLD`, `ISSTOCKED`, `ISSUMMARY`, `ISVERIFIED`, `ISWEBSTOREFEATURED`, `LOWLEVEL`, `M_PRODUCT_CATEGORY_ID`, `M_PRODUCT_ID`, `NAME`, `PRODUCTTYPE`, `UNITSPERPACK`, `UPDATED`, `UPDATEDBY`, `VALUE` never NULL. | not_null (32 columns): not run 32 |
| CON-2367 | `silver_ADEMPIERE.M_PRODUCT` has one row per `M_PRODUCT_ID`. | unique: not run |
| CON-5210 | `ADEMPIERE__M_PRODUCT`.`AD_CLIENT_ID` references ADEMPIERE__AD_CLIENT."AD_CLIENT_ID". | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID": not run |
| CON-5211 | `ADEMPIERE__M_PRODUCT`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-5212 | `ADEMPIERE__M_PRODUCT`.`C_REVENUERECOGNITION_ID` references ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID". | relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID": not run |
| CON-5213 | `ADEMPIERE__M_PRODUCT`.`C_SUBSCRIPTIONTYPE_ID` references ADEMPIERE__C_SUBSCRIPTIONTYPE."C_SUBSCRIPTIONTYPE_ID". | relationships → ADEMPIERE__C_SUBSCRIPTIONTYPE."C_SUBSCRIPTIONTYPE_ID": not run |
| CON-5214 | `ADEMPIERE__M_PRODUCT`.`C_TAXCATEGORY_ID` references ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID". | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID": not run |
| CON-5215 | `ADEMPIERE__M_PRODUCT`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-5216 | `ADEMPIERE__M_PRODUCT`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-5217 | `ADEMPIERE__M_PRODUCT`.`M_ATTRIBUTESET_ID` references ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID". | relationships → ADEMPIERE__M_ATTRIBUTESET."M_ATTRIBUTESET_ID": not run |
| CON-5218 | `ADEMPIERE__M_PRODUCT`.`M_FREIGHTCATEGORY_ID` references ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID". | relationships → ADEMPIERE__M_FREIGHTCATEGORY."M_FREIGHTCATEGORY_ID": not run |
| CON-5219 | `ADEMPIERE__M_PRODUCT`.`M_LOCATOR_ID` references ADEMPIERE__M_LOCATOR."M_LOCATOR_ID". | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID": not run |
| CON-5220 | `ADEMPIERE__M_PRODUCT`.`M_PARTTYPE_ID` references ADEMPIERE__M_PARTTYPE."M_PARTTYPE_ID". | relationships → ADEMPIERE__M_PARTTYPE."M_PARTTYPE_ID": not run |
| CON-5221 | `ADEMPIERE__M_PRODUCT`.`M_PRODUCT_CATEGORY_ID` references ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID". | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID": not run |
| CON-5222 | `ADEMPIERE__M_PRODUCT`.`R_MAILTEXT_ID` references ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID". | relationships → ADEMPIERE__R_MAILTEXT."R_MAILTEXT_ID": not run |
| CON-5223 | `ADEMPIERE__M_PRODUCT`.`SALESREP_ID` references ADEMPIERE__AD_USER."AD_USER_ID". | relationships → ADEMPIERE__AD_USER."AD_USER_ID": not run |
| CON-5224 | `ADEMPIERE__M_PRODUCT`.`S_EXPENSETYPE_ID` references ADEMPIERE__S_EXPENSETYPE."S_EXPENSETYPE_ID". | relationships → ADEMPIERE__S_EXPENSETYPE."S_EXPENSETYPE_ID": not run |
| CON-5225 | `ADEMPIERE__M_PRODUCT`.`S_RESOURCE_ID` references ADEMPIERE__S_RESOURCE."S_RESOURCE_ID". | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 49 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_PRODUCT` — [model page](../../target/silver/tables/adempiere__m_product.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__m_product-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
