---
title: "TR-453 ADEMPIERE__C_ORDER"
order: 852
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.083d97
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-453 ADEMPIERE__C_ORDER

How `silver_ADEMPIERE.C_ORDER` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-453 |
| Input | `bronze_idem_ADEMPIERE.C_ORDER` (from [ADEMPIERE.C_ORDER](../../source/data-model/c/c_order.md)) |
| Output | `silver_ADEMPIERE.C_ORDER` — [model page](../../target/silver/tables/adempiere__c_order.md) |
| Type | standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.C_ORDER`.
2. (bronze) Keep every input column.
3. (result) Read `bronze`.
4. 19 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSOTRX`, `PROCESSING`, `PROCESSED`, `ISAPPROVED`, `ISCREDITAPPROVED`, `ISDELIVERED`, `ISINVOICED`, `ISPRINTED`, `ISTRANSFERRED`, `ISSELECTED`, `ISDISCOUNTPRINTED`, `ISTAXINCLUDED`, `POSTED`, `SENDEMAIL`, `ISSELFSERVICE`, `ISDROPSHIP`, `ISPAYSCHEDULEVALID`, `ISPRIVILEDGEDRATE`.
5. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
6. (result) Pass through `C_ORDER_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DOCSTATUS`, `DOCACTION`, `C_DOCTYPE_ID`, `C_DOCTYPETARGET_ID` and 61 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-1846 | `silver_ADEMPIERE.C_ORDER`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CURRENCY_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_ORDER_ID`, `C_PAYMENTTERM_ID`, `DATEACCT`, `DATEORDERED`, `DELIVERYRULE`, `DELIVERYVIARULE`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `FREIGHTCOSTRULE`, `GRANDTOTAL`, `INVOICERULE`, `ISACTIVE`, `ISAPPROVED`, `ISCREDITAPPROVED`, `ISDELIVERED`, `ISDISCOUNTPRINTED`, `ISDROPSHIP`, `ISINVOICED`, `ISPAYSCHEDULEVALID`, `ISPRINTED`, `ISPRIVILEDGEDRATE`, `ISSELECTED`, `ISSELFSERVICE`, `ISSOTRX`, `ISTAXINCLUDED`, `ISTRANSFERRED`, `M_PRICELIST_ID`, `M_WAREHOUSE_ID`, `PAYMENTRULE`, `POSTED`, `PRIORITYRULE`, `PROCESSED`, `SENDEMAIL`, `TOTALLINES`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (46 columns): not run 46 |
| CON-2690 | `silver_ADEMPIERE.C_ORDER` has one row per `C_ORDER_ID`. | unique: not run |
| CON-289 | `ADEMPIERE__C_ORDER`.`DELIVERYRULE`: accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment (from application code). | accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment: not run |
| CON-290 | `ADEMPIERE__C_ORDER`.`DELIVERYVIARULE`: accepted values `D` Delivery, `P` Pickup, `S` Shipper (from application code). | accepted values `D` Delivery, `P` Pickup, `S` Shipper: not run |
| CON-291 | `ADEMPIERE__C_ORDER`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-292 | `ADEMPIERE__C_ORDER`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-293 | `ADEMPIERE__C_ORDER`.`FREIGHTCOSTRULE`: accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account (from application code). | accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account: not run |
| CON-294 | `ADEMPIERE__C_ORDER`.`INVOICERULE`: accepted values `D` After Delivery, `I` Immediate, `O` After Order delivered, `S` Customer Schedule after Delivery (from application code). | accepted values `D` After Delivery, `I` Immediate, `O` After Order delivered, `S` Customer Schedule after Delivery: not run |
| CON-295 | `ADEMPIERE__C_ORDER`.`PAYMENTRULE`: accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit (from application code). | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit: not run |
| CON-296 | `ADEMPIERE__C_ORDER`.`PRIORITYRULE`: accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor (from application code). | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor: not run |

- **38 foreign key rules** of one kind, like `ADEMPIERE__C_ORDER`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_USER_ID`, `BILL_BPARTNER_ID`, `BILL_LOCATION_ID`, `BILL_USER_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CAMPAIGN_ID`, `C_CASHLINE_ID`, `C_CASHPLANLINE_ID`, `C_CHARGE_ID`, `C_CONVERSIONTYPE_ID`, `C_CURRENCY_ID`, `C_DOCTYPETARGET_ID`, `C_DOCTYPE_ID`, `C_OPPORTUNITY_ID`, `C_ORDERSOURCE_ID`, `C_PAYMENTTERM_ID`, `C_PAYMENT_ID`, `C_POS_ID`, `C_PROJECT_ID`, `DROPSHIP_BPARTNER_ID`, `DROPSHIP_LOCATION_ID`, `DROPSHIP_USER_ID`, `LINK_ORDER_ID`, `M_FREIGHTCATEGORY_ID`, `M_PRICELIST_ID`, `M_SHIPPER_ID`, `M_WAREHOUSE_ID`, `PAY_BPARTNER_ID`, `PAY_LOCATION_ID`, `QUOTATIONORDER_ID`, `REF_ORDER_ID`, `SALESREP_ID`, `USER1_ID`, `USER2_ID` (CON-4781 to CON-4818; tests: not run 38).

## Error handling

- No row is dropped by a filter.
- 85 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 8 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.C_ORDER` — [model page](../../target/silver/tables/adempiere__c_order.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__c_order-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
