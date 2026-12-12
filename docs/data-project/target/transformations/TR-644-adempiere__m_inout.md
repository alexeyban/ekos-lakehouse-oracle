---
title: "TR-644 ADEMPIERE__M_INOUT"
order: 1043
ekos_generated: true
doc_id: PR-TR
purpose: "One specification per transformation, with type, numbered logic steps, rules and error handling."
owner: "Data Engineer"
status: generated
version: 2.a1d68e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# TR-644 ADEMPIERE__M_INOUT

How `silver_ADEMPIERE.M_INOUT` is built from 1 input(s), step by step, which rules check it and what happens when a check fails. For engineers changing or reviewing the transformation.

|  |  |
|---|---|
| ID | TR-644 |
| Input | `bronze_idem_ADEMPIERE.M_INOUT` (from [ADEMPIERE.M_INOUT](../../source/data-model/m/m_inout.md)) |
| Output | `silver_ADEMPIERE.M_INOUT` — [model page](../../target/silver/tables/adempiere__m_inout.md) |
| Type | deduplication, filter, standardization |
| Execution | `dbt build` (table), in the Dagster job `bronze` on `0 * * * *`, after its inputs |
| Owner | _not stated (`owners` in lakehouse-docs.toml)_ |
| Specification | complete |

## Logic

1. (bronze) Read `bronze_idem_ADEMPIERE.M_INOUT`.
2. (bronze) Keep every input column.
3. (latest) Read `bronze`.
4. (latest) Number the rows of each `M_INOUT_ID` by `_ekos_loaded_at`, newest first.
5. (latest) Keep every input column.
6. (result) Read `latest`.
7. (result) Keep the latest row per `M_INOUT_ID` by `_ekos_loaded_at`.
8. (result) Drop rows deleted in the source (`_ekos_op = 'delete'`).
9. 14 Y/N flags become booleans (`Y` true, `N` false): `ISACTIVE`, `ISSOTRX`, `POSTED`, `PROCESSING`, `PROCESSED`, `ISPRINTED`, `CREATEFROM`, `GENERATETO`, `SENDEMAIL`, `ISINTRANSIT`, `ISAPPROVED`, `ISINDISPUTE`, `ISDROPSHIP`, `ISALTERNATERETURNADDRESS`.
10. (result) Rename `_ekos_loaded_at` to `_ekos_bronze_loaded_at`.
11. (result) Pass through `M_INOUT_ID`, `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `UPDATED`, `UPDATEDBY`, `DOCUMENTNO`, `DOCACTION`, `DOCSTATUS`, `C_DOCTYPE_ID`, `DESCRIPTION` and 52 more.

## Business rules and constraints

| ID | Rule | Checked by |
|---|---|---|
| CON-2035 | `silver_ADEMPIERE.M_INOUT`: `AD_CLIENT_ID`, `AD_ORG_ID`, `CREATED`, `CREATEDBY`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_DOCTYPE_ID`, `DATEACCT`, `DELIVERYRULE`, `DELIVERYVIARULE`, `DOCACTION`, `DOCSTATUS`, `DOCUMENTNO`, `FREIGHTCOSTRULE`, `ISACTIVE`, `ISALTERNATERETURNADDRESS`, `ISAPPROVED`, `ISINDISPUTE`, `ISINTRANSIT`, `ISPRINTED`, `ISSOTRX`, `MOVEMENTDATE`, `MOVEMENTTYPE`, `M_INOUT_ID`, `M_WAREHOUSE_ID`, `POSTED`, `PRIORITYRULE`, `PROCESSED`, `SENDEMAIL`, `UPDATED`, `UPDATEDBY` never NULL. | not_null (31 columns): not run 31 |
| CON-2878 | `silver_ADEMPIERE.M_INOUT` has one row per `M_INOUT_ID`. | unique: not run |
| CON-391 | `ADEMPIERE__M_INOUT`.`DELIVERYRULE`: accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment (from application code). | accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment: not run |
| CON-392 | `ADEMPIERE__M_INOUT`.`DELIVERYVIARULE`: accepted values `D` Delivery, `P` Pickup, `S` Shipper (from application code). | accepted values `D` Delivery, `P` Pickup, `S` Shipper: not run |
| CON-393 | `ADEMPIERE__M_INOUT`.`DOCACTION`: accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock (from application code). | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock: not run |
| CON-394 | `ADEMPIERE__M_INOUT`.`DOCSTATUS`: accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment (from application code). | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment: not run |
| CON-395 | `ADEMPIERE__M_INOUT`.`FOB`: accepted values `A_DFOBO` FOB Origin, `B_EXW` Ex Works, `CFR` CFR - Cost and Freight, `CIF` CIF - Cost, Insurance, and Freight (FedEx), `CIP` CIP - Carriage and Insurance Paid To (FedEx), `CPT` CPT - Carriage Paid To, `DAF` DAF - Delivered at Frontier, `DDP` DDP - Delivered Duty Paid (FedEx), `DDU` DDU - Delivered Duty Unpaid (FedEx), `DEQ` DEQ - Delivered Ex Quay, `DES` DES - Delivered Ex Ship, `DFOBD` Domestic FOB Destination, `EXW` EXW - Ex Works (FedEx), `FAS` FAS - Free Alongside Ship, `FCA` FCA - Free Carrier (FedEx), `FOB` FOB - Free on Board (FedEx) (from application code). | accepted values `A_DFOBO` FOB Origin, `B_EXW` Ex Works, `CFR` CFR - Cost and Freight, `CIF` CIF - Cost, Insurance, and Freight (FedEx), `CIP` CIP - Carriage and Insurance Paid To (FedEx), `CPT` CPT - Carriage Paid To, `DAF` DAF - Delivered at Frontier, `DDP` DDP - Delivered Duty Paid (FedEx), `DDU` DDU - Delivered Duty Unpaid (FedEx), `DEQ` DEQ - Delivered Ex Quay, `DES` DES - Delivered Ex Ship, `DFOBD` Domestic FOB Destination, `EXW` EXW - Ex Works (FedEx), `FAS` FAS - Free Alongside Ship, `FCA` FCA - Free Carrier (FedEx), `FOB` FOB - Free on Board (FedEx): not run |
| CON-396 | `ADEMPIERE__M_INOUT`.`FREIGHTCHARGES`: accepted values `A_Col` Collect, `B_3P` 3rd Party, `C_Con` Consignee, `D_PP` Prepaid, `E_PPB` Prepaid and Bill (from application code). | accepted values `A_Col` Collect, `B_3P` 3rd Party, `C_Con` Consignee, `D_PP` Prepaid, `E_PPB` Prepaid and Bill: not run |
| CON-397 | `ADEMPIERE__M_INOUT`.`FREIGHTCOSTRULE`: accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account (from application code). | accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account: not run |
| CON-398 | `ADEMPIERE__M_INOUT`.`INSURANCE`: accepted values `1` Insure, `2` Do Not Insure (from application code). | accepted values `1` Insure, `2` Do Not Insure: not run |
| CON-399 | `ADEMPIERE__M_INOUT`.`MOVEMENTTYPE`: accepted values `C+` Customer Returns, `C-` Customer Shipment, `I+` Inventory In, `I-` Inventory Out, `M+` Movement To, `M-` Movement From, `P+` Production +, `P-` Production -, `V+` Vendor Receipts, `V-` Vendor Returns, `W+` Work Order +, `W-` Work Order - (from application code). | accepted values `C+` Customer Returns, `C-` Customer Shipment, `I+` Inventory In, `I-` Inventory Out, `M+` Movement To, `M-` Movement From, `P+` Production +, `P-` Production -, `V+` Vendor Receipts, `V-` Vendor Returns, `W+` Work Order +, `W-` Work Order -: not run |
| CON-400 | `ADEMPIERE__M_INOUT`.`PRIORITYRULE`: accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor (from application code). | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor: not run |

- **26 foreign key rules** of one kind, like `ADEMPIERE__M_INOUT`.`AD_ORGTRX_ID` references ADEMPIERE__AD_ORG."AD_ORG_ID" on `AD_ORGTRX_ID`, `AD_ORG_ID`, `AD_USER_ID`, `C_ACTIVITY_ID`, `C_BPARTNER_ID`, `C_BPARTNER_LOCATION_ID`, `C_CAMPAIGN_ID`, `C_CHARGE_ID`, `C_DOCTYPE_ID`, `C_INVOICE_ID`, `C_ORDER_ID`, `C_PROJECT_ID`, `DROPSHIP_BPARTNER_ID`, `DROPSHIP_LOCATION_ID`, `DROPSHIP_USER_ID`, `M_RMA_ID`, `M_SHIPPER_ID`, `M_WAREHOUSE_ID`, `REF_INOUT_ID`, `RETURNBPARTNER_ID`, `RETURNLOCATION_ID`, `RETURNUSER_ID`, `REVERSAL_ID`, `SALESREP_ID`, `USER1_ID`, `USER2_ID` (CON-5578 to CON-5603; tests: not run 26).

## Error handling

- Rows dropped, not kept anywhere: older versions of each M_INOUT_ID; rows deleted in the source (tombstones).
- 58 test(s) stop the build when they fail: `dbt build` skips the models downstream and the table's health becomes `failing`.
- 10 test(s) only warn: the build continues and the warning is recorded.

## Outputs

- `silver_ADEMPIERE.M_INOUT` — [model page](../../target/silver/tables/adempiere__m_inout.md)
- run results (status, rows, time) recorded in the ledger by `lakehouse run-report` after each build
- no rejected-records table

<!-- Sections for people to fill in: write between a pair of markers below; the next generation moves the text to its place on the page. -->
<!-- ekos:manual id="tr-adempiere__m_inout-why" -->
<!-- Why this transformation exists, or a link to the architecture decision that decided it. -->
<!-- /ekos:manual -->
