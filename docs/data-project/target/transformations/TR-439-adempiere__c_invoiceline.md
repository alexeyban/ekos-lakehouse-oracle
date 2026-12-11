---
title: "TR-439 ADEMPIERE__C_INVOICELINE"
order: 838
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 1.7f6923
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# TR-439 ADEMPIERE__C_INVOICELINE

|  |  |
|---|---|
| ID | TR-439 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICELINE` (from [ADEMPIERE.C_INVOICELINE](../../source/tables/adempiere.c_invoiceline.md)) |
| Output | `silver_ADEMPIERE.C_INVOICELINE` — [model page](../../target/silver/tables/adempiere__c_invoiceline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_INVOICELINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. (result) `ISACTIVE` = computed as `CASE "ISACTIVE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
5. (result) `ISDESCRIPTION` = computed as `CASE "ISDESCRIPTION" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
6. (result) `ISPRINTED` = computed as `CASE "ISPRINTED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
7. (result) `PROCESSED` = computed as `CASE "PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
8. (result) `A_CREATEASSET` = computed as `CASE "A_CREATEASSET" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
9. (result) `A_PROCESSED` = computed as `CASE "A_PROCESSED" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
10. (result) `ISFIXEDASSETINVOICE` = computed as `CASE "ISFIXEDASSETINVOICE" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END`.
11. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
12. (result) Pass through `C_INVOICELINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_INVOICE_ID`, `C_ORDERLINE_ID`, `M_INOUTLINE_ID`, `LINE`, `DESCRIPTION` and 32 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| BR-284 | `ADEMPIERE__C_INVOICELINE`.`A_CAPVSEXP`: accepted_values ['Cap', 'Exp'] (from application code). | accepted_values ['Cap', 'Exp']: not run |
| CON-1291 | `silver_ADEMPIERE.C_INVOICELINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_INVOICELINE_ID`, `C_INVOICE_ID`, `ISACTIVE`, `ISDESCRIPTION`, `ISPRINTED`, `LINE`, `LINENETAMT`, `PRICEACTUAL`, `PRICEENTERED`, `PRICELIMIT`, `PRICELIST`, `PROCESSED`, `QTYENTERED`, `QTYINVOICED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |
| CON-2135 | `silver_ADEMPIERE.C_INVOICELINE` has one row per `C_INVOICELINE_ID`. | unique: not run |
| CON-4179 | `ADEMPIERE__C_INVOICELINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4180 | `ADEMPIERE__C_INVOICELINE`.`AD_ORG_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID". | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID": not run |
| CON-4181 | `ADEMPIERE__C_INVOICELINE`.`A_ASSET_GROUP_ID` references ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID". | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID": not run |
| CON-4182 | `ADEMPIERE__C_INVOICELINE`.`A_ASSET_ID` references ADEMPIERE__A_ASSET."A_ASSET_ID". | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID": not run |
| CON-4183 | `ADEMPIERE__C_INVOICELINE`.`C_1099BOX_ID` references ADEMPIERE__C_1099BOX."C_1099BOX_ID". | relationships → ADEMPIERE__C_1099BOX."C_1099BOX_ID": not run |
| CON-4184 | `ADEMPIERE__C_INVOICELINE`.`C_ACTIVITY_ID` references ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID". | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID": not run |
| CON-4185 | `ADEMPIERE__C_INVOICELINE`.`C_CAMPAIGN_ID` references ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID". | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID": not run |
| CON-4186 | `ADEMPIERE__C_INVOICELINE`.`C_CHARGE_ID` references ADEMPIERE__C_CHARGE."C_CHARGE_ID". | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID": not run |
| CON-4187 | `ADEMPIERE__C_INVOICELINE`.`C_INVOICE_ID` references ADEMPIERE__C_INVOICE."C_INVOICE_ID". | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID": not run |
| CON-4188 | `ADEMPIERE__C_INVOICELINE`.`C_ORDERLINE_ID` references ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID". | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID": not run |
| CON-4189 | `ADEMPIERE__C_INVOICELINE`.`C_PROJECTPHASE_ID` references ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID". | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID": not run |
| CON-4190 | `ADEMPIERE__C_INVOICELINE`.`C_PROJECTTASK_ID` references ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID". | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID": not run |
| CON-4191 | `ADEMPIERE__C_INVOICELINE`.`C_PROJECT_ID` references ADEMPIERE__C_PROJECT."C_PROJECT_ID". | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID": not run |
| CON-4192 | `ADEMPIERE__C_INVOICELINE`.`C_TAX_ID` references ADEMPIERE__C_TAX."C_TAX_ID". | relationships → ADEMPIERE__C_TAX."C_TAX_ID": not run |
| CON-4193 | `ADEMPIERE__C_INVOICELINE`.`C_UOM_ID` references ADEMPIERE__C_UOM."C_UOM_ID". | relationships → ADEMPIERE__C_UOM."C_UOM_ID": not run |
| CON-4194 | `ADEMPIERE__C_INVOICELINE`.`M_ATTRIBUTESETINSTANCE_ID` references ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID". | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID": not run |
| CON-4195 | `ADEMPIERE__C_INVOICELINE`.`M_INOUTLINE_ID` references ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID". | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID": not run |
| CON-4196 | `ADEMPIERE__C_INVOICELINE`.`M_PRODUCT_ID` references ADEMPIERE__M_PRODUCT."M_PRODUCT_ID". | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID": not run |
| CON-4197 | `ADEMPIERE__C_INVOICELINE`.`M_RMALINE_ID` references ADEMPIERE__M_RMALINE."M_RMALINE_ID". | relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID": not run |
| CON-4198 | `ADEMPIERE__C_INVOICELINE`.`REF_INVOICELINE_ID` references ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID". | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID": not run |
| CON-4199 | `ADEMPIERE__C_INVOICELINE`.`S_RESOURCEASSIGNMENT_ID` references ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID". | relationships → ADEMPIERE__S_RESOURCEASSIGNMENT."S_RESOURCEASSIGNMENT_ID": not run |
| CON-4200 | `ADEMPIERE__C_INVOICELINE`.`USER1_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |
| CON-4201 | `ADEMPIERE__C_INVOICELINE`.`USER2_ID` references ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID". | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID": not run |

## Error handling

- No row is dropped by a filter.
- 44 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_INVOICELINE` — [model page](../../target/silver/tables/adempiere__c_invoiceline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

## Why

<!-- ekos:manual id="tr-adempiere__c_invoiceline-why" -->
_Why this transformation exists, or a link to the architecture decision that decided it._
<!-- /ekos:manual -->
