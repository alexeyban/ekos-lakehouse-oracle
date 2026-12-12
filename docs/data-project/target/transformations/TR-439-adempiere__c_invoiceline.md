---
title: "TR-439 ADEMPIERE__C_INVOICELINE"
order: 838
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.37bba1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-439 ADEMPIERE__C_INVOICELINE

How `silver_ADEMPIERE.C_INVOICELINE` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-439 |
| Input | `bronze_idem_ADEMPIERE.C_INVOICELINE` (from [ADEMPIERE.C_INVOICELINE](../../source/data-model/c/c_invoiceline.md)) |
| Output | `silver_ADEMPIERE.C_INVOICELINE` — [model page](../../target/silver/tables/adempiere__c_invoiceline.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_INVOICELINE`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 7 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISDESCRIPTION`, `ISPRINTED`, `PROCESSED`, `A_CREATEASSET`, `A_PROCESSED`, `ISFIXEDASSETINVOICE`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_INVOICELINE_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `C_INVOICE_ID`, `C_ORDERLINE_ID`, `M_INOUTLINE_ID`, `LINE`, `DESCRIPTION` and 32 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1832 | `silver_ADEMPIERE.C_INVOICELINE`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_INVOICELINE_ID`, `C_INVOICE_ID`, `ISACTIVE`, `ISDESCRIPTION`, `ISPRINTED`, `LINE`, `LINENETAMT`, `PRICEACTUAL`, `PRICEENTERED`, `PRICELIMIT`, `PRICELIST`, `PROCESSED`, `QTYENTERED`, `QTYINVOICED`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (20 columns): not run 20 |
| CON-2676 | `silver_ADEMPIERE.C_INVOICELINE` has one row per `C_INVOICELINE_ID`. | unique: not run |
| CON-284 | `ADEMPIERE__C_INVOICELINE`.`A_CAPVSEXP`: accepted values `Cap` Capital, `Exp` Expense (from application code). | accepted values `Cap` Capital, `Exp` Expense: not run |

- **23 foreign key rules** of one kind, like `ADEMPIERE__C_INVOICELINE`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_ORG_ID`, `A_ASSET_GROUP_ID`, `A_ASSET_ID`, `C_1099BOX_ID`, `C_ACTIVITY_ID`, `C_CAMPAIGN_ID`, `C_CHARGE_ID`, `C_INVOICE_ID`, `C_ORDERLINE_ID`, `C_PROJECTPHASE_ID`, `C_PROJECTTASK_ID`, `C_PROJECT_ID`, `C_TAX_ID`, `C_UOM_ID`, `M_ATTRIBUTESETINSTANCE_ID`, `M_INOUTLINE_ID`, `M_PRODUCT_ID`, `M_RMALINE_ID`, `REF_INVOICELINE_ID`, `S_RESOURCEASSIGNMENT_ID`, `USER1_ID`, `USER2_ID` (CON-4720 to CON-4742; tests: not run 23).

## Error handling

- No row is dropped by a filter.
- 44 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 1 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_INVOICELINE` — [model page](../../target/silver/tables/adempiere__c_invoiceline.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_invoiceline-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
