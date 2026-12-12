---
title: "ADEMPIERE__M_INOUT"
order: 843
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4fbcb0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_INOUT

The silver table `silver_ADEMPIERE.M_INOUT` holds the source table `ADEMPIERE.M_INOUT` cleaned and typed for use: 78 column(s) checked by 68 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Shipment & Customer Returns, Receipts & Vendor Returns

|  |  |
|---|---|
| Source | [ADEMPIERE.M_INOUT](../../../source/data-model/m/m_inout.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_INOUT` |
| Relation | `silver_ADEMPIERE.M_INOUT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_INOUT.sql` |
| Materialized | table |
| Key | M_INOUT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_INOUT_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_INOUT.M_INOUT_ID](../../../source/data-model/m/m_inout.md) | `latest."m_inout_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_INOUT.AD_CLIENT_ID](../../../source/data-model/m/m_inout.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_INOUT.AD_ORG_ID](../../../source/data-model/m/m_inout.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_INOUT.ISACTIVE](../../../source/data-model/m/m_inout.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_INOUT.CREATED](../../../source/data-model/m/m_inout.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_INOUT.CREATEDBY](../../../source/data-model/m/m_inout.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_INOUT.UPDATED](../../../source/data-model/m/m_inout.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_INOUT.UPDATEDBY](../../../source/data-model/m/m_inout.md) | `latest."updatedby"` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.M_INOUT.ISSOTRX](../../../source/data-model/m/m_inout.md) | `CASE latest."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.M_INOUT.DOCUMENTNO](../../../source/data-model/m/m_inout.md) | `latest."documentno"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.M_INOUT.DOCACTION](../../../source/data-model/m/m_inout.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.M_INOUT.DOCSTATUS](../../../source/data-model/m/m_inout.md) | `latest."docstatus"` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.M_INOUT.POSTED](../../../source/data-model/m/m_inout.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.M_INOUT.PROCESSING](../../../source/data-model/m/m_inout.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_INOUT.PROCESSED](../../../source/data-model/m/m_inout.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.M_INOUT.C_DOCTYPE_ID](../../../source/data-model/m/m_inout.md) | `latest."c_doctype_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_INOUT.DESCRIPTION](../../../source/data-model/m/m_inout.md) | `latest."description"` |
| `C_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.M_INOUT.C_ORDER_ID](../../../source/data-model/m/m_inout.md) | `latest."c_order_id"` |
| `DATEORDERED` | `timestamp(6)` |  | [ADEMPIERE.M_INOUT.DATEORDERED](../../../source/data-model/m/m_inout.md) | `latest."dateordered"` |
| `ISPRINTED` | `boolean` | not_null | [ADEMPIERE.M_INOUT.ISPRINTED](../../../source/data-model/m/m_inout.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MOVEMENTTYPE` | `varchar` | not_null, accepted values `C+` Customer Returns, `C-` Customer Shipment, `I+` Inventory In, `I-` Inventory Out, `M+` Movement To, `M-` Movement From, `P+` Production +, `P-` Production -, `V+` Vendor Receipts, `V-` Vendor Returns, `W+` Work Order +, `W-` Work Order - | [ADEMPIERE.M_INOUT.MOVEMENTTYPE](../../../source/data-model/m/m_inout.md) | `latest."movementtype"` |
| `MOVEMENTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.M_INOUT.MOVEMENTDATE](../../../source/data-model/m/m_inout.md) | `latest."movementdate"` |
| `DATEACCT` | `timestamp(6)` | not_null | [ADEMPIERE.M_INOUT.DATEACCT](../../../source/data-model/m/m_inout.md) | `latest."dateacct"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_INOUT.C_BPARTNER_ID](../../../source/data-model/m/m_inout.md) | `latest."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_INOUT.C_BPARTNER_LOCATION_ID](../../../source/data-model/m/m_inout.md) | `latest."c_bpartner_location_id"` |
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_INOUT.M_WAREHOUSE_ID](../../../source/data-model/m/m_inout.md) | `latest."m_warehouse_id"` |
| `POREFERENCE` | `varchar` |  | [ADEMPIERE.M_INOUT.POREFERENCE](../../../source/data-model/m/m_inout.md) | `latest."poreference"` |
| `DELIVERYRULE` | `varchar` | not_null, accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment | [ADEMPIERE.M_INOUT.DELIVERYRULE](../../../source/data-model/m/m_inout.md) | `latest."deliveryrule"` |
| `FREIGHTCOSTRULE` | `varchar` | not_null, accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account | [ADEMPIERE.M_INOUT.FREIGHTCOSTRULE](../../../source/data-model/m/m_inout.md) | `latest."freightcostrule"` |
| `FREIGHTAMT` | `decimal(38,0)` |  | [ADEMPIERE.M_INOUT.FREIGHTAMT](../../../source/data-model/m/m_inout.md) | `latest."freightamt"` |
| `DELIVERYVIARULE` | `varchar` | not_null, accepted values `D` Delivery, `P` Pickup, `S` Shipper | [ADEMPIERE.M_INOUT.DELIVERYVIARULE](../../../source/data-model/m/m_inout.md) | `latest."deliveryviarule"` |
| `M_SHIPPER_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.M_INOUT.M_SHIPPER_ID](../../../source/data-model/m/m_inout.md) | `latest."m_shipper_id"` |
| `C_CHARGE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.M_INOUT.C_CHARGE_ID](../../../source/data-model/m/m_inout.md) | `latest."c_charge_id"` |
| `CHARGEAMT` | `decimal(38,0)` |  | [ADEMPIERE.M_INOUT.CHARGEAMT](../../../source/data-model/m/m_inout.md) | `latest."chargeamt"` |
| `PRIORITYRULE` | `varchar` | not_null, accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | [ADEMPIERE.M_INOUT.PRIORITYRULE](../../../source/data-model/m/m_inout.md) | `latest."priorityrule"` |
| `DATEPRINTED` | `timestamp(6)` |  | [ADEMPIERE.M_INOUT.DATEPRINTED](../../../source/data-model/m/m_inout.md) | `latest."dateprinted"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.M_INOUT.C_INVOICE_ID](../../../source/data-model/m/m_inout.md) | `latest."c_invoice_id"` |
| `CREATEFROM` | `boolean` |  | [ADEMPIERE.M_INOUT.CREATEFROM](../../../source/data-model/m/m_inout.md) | `CASE latest."createfrom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GENERATETO` | `boolean` |  | [ADEMPIERE.M_INOUT.GENERATETO](../../../source/data-model/m/m_inout.md) | `CASE latest."generateto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SENDEMAIL` | `boolean` | not_null | [ADEMPIERE.M_INOUT.SENDEMAIL](../../../source/data-model/m/m_inout.md) | `CASE latest."sendemail" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_INOUT.AD_USER_ID](../../../source/data-model/m/m_inout.md) | `latest."ad_user_id"` |
| `SALESREP_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_INOUT.SALESREP_ID](../../../source/data-model/m/m_inout.md) | `latest."salesrep_id"` |
| `NOPACKAGES` | `bigint` |  | [ADEMPIERE.M_INOUT.NOPACKAGES](../../../source/data-model/m/m_inout.md) | `latest."nopackages"` |
| `PICKDATE` | `timestamp(6)` |  | [ADEMPIERE.M_INOUT.PICKDATE](../../../source/data-model/m/m_inout.md) | `latest."pickdate"` |
| `SHIPDATE` | `timestamp(6)` |  | [ADEMPIERE.M_INOUT.SHIPDATE](../../../source/data-model/m/m_inout.md) | `latest."shipdate"` |
| `TRACKINGNO` | `varchar` |  | [ADEMPIERE.M_INOUT.TRACKINGNO](../../../source/data-model/m/m_inout.md) | `latest."trackingno"` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_INOUT.AD_ORGTRX_ID](../../../source/data-model/m/m_inout.md) | `latest."ad_orgtrx_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.M_INOUT.C_PROJECT_ID](../../../source/data-model/m/m_inout.md) | `latest."c_project_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.M_INOUT.C_CAMPAIGN_ID](../../../source/data-model/m/m_inout.md) | `latest."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.M_INOUT.C_ACTIVITY_ID](../../../source/data-model/m/m_inout.md) | `latest."c_activity_id"` |
| `USER1_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_INOUT.USER1_ID](../../../source/data-model/m/m_inout.md) | `latest."user1_id"` |
| `USER2_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_INOUT.USER2_ID](../../../source/data-model/m/m_inout.md) | `latest."user2_id"` |
| `DATERECEIVED` | `timestamp(6)` |  | [ADEMPIERE.M_INOUT.DATERECEIVED](../../../source/data-model/m/m_inout.md) | `latest."datereceived"` |
| `ISINTRANSIT` | `boolean` | not_null | [ADEMPIERE.M_INOUT.ISINTRANSIT](../../../source/data-model/m/m_inout.md) | `CASE latest."isintransit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REF_INOUT_ID` | `bigint` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.M_INOUT.REF_INOUT_ID](../../../source/data-model/m/m_inout.md) | `latest."ref_inout_id"` |
| `CREATECONFIRM` | `varchar` |  | [ADEMPIERE.M_INOUT.CREATECONFIRM](../../../source/data-model/m/m_inout.md) | `latest."createconfirm"` |
| `CREATEPACKAGE` | `varchar` |  | [ADEMPIERE.M_INOUT.CREATEPACKAGE](../../../source/data-model/m/m_inout.md) | `latest."createpackage"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.M_INOUT.ISAPPROVED](../../../source/data-model/m/m_inout.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINDISPUTE` | `boolean` | not_null | [ADEMPIERE.M_INOUT.ISINDISPUTE](../../../source/data-model/m/m_inout.md) | `CASE latest."isindispute" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VOLUME` | `decimal(38,10)` |  | [ADEMPIERE.M_INOUT.VOLUME](../../../source/data-model/m/m_inout.md) | `latest."volume"` |
| `WEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.M_INOUT.WEIGHT](../../../source/data-model/m/m_inout.md) | `latest."weight"` |
| `M_RMA_ID` | `bigint` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | [ADEMPIERE.M_INOUT.M_RMA_ID](../../../source/data-model/m/m_inout.md) | `latest."m_rma_id"` |
| `REVERSAL_ID` | `bigint` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.M_INOUT.REVERSAL_ID](../../../source/data-model/m/m_inout.md) | `latest."reversal_id"` |
| `ISDROPSHIP` | `boolean` |  | [ADEMPIERE.M_INOUT.ISDROPSHIP](../../../source/data-model/m/m_inout.md) | `CASE latest."isdropship" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DROPSHIP_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_INOUT.DROPSHIP_BPARTNER_ID](../../../source/data-model/m/m_inout.md) | `latest."dropship_bpartner_id"` |
| `DROPSHIP_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_INOUT.DROPSHIP_LOCATION_ID](../../../source/data-model/m/m_inout.md) | `latest."dropship_location_id"` |
| `DROPSHIP_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_INOUT.DROPSHIP_USER_ID](../../../source/data-model/m/m_inout.md) | `latest."dropship_user_id"` |
| `PROCESSEDON` | `decimal(38,0)` |  | [ADEMPIERE.M_INOUT.PROCESSEDON](../../../source/data-model/m/m_inout.md) | `latest."processedon"` |
| `M_INOUT_UU` | `varchar` |  | [ADEMPIERE.M_INOUT.M_INOUT_UU](../../../source/data-model/m/m_inout.md) | `latest."m_inout_uu"` |
| `FREIGHTCHARGES` | `varchar` | accepted values `A_Col` Collect, `B_3P` 3rd Party, `C_Con` Consignee, `D_PP` Prepaid, `E_PPB` Prepaid and Bill | [ADEMPIERE.M_INOUT.FREIGHTCHARGES](../../../source/data-model/m/m_inout.md) | `latest."freightcharges"` |
| `SHIPPERACCOUNT` | `varchar` |  | [ADEMPIERE.M_INOUT.SHIPPERACCOUNT](../../../source/data-model/m/m_inout.md) | `latest."shipperaccount"` |
| `INSURANCE` | `varchar` | accepted values `1` Insure, `2` Do Not Insure | [ADEMPIERE.M_INOUT.INSURANCE](../../../source/data-model/m/m_inout.md) | `latest."insurance"` |
| `FOB` | `varchar` | accepted values `A_DFOBO` FOB Origin, `B_EXW` Ex Works, `CFR` CFR - Cost and Freight, `CIF` CIF - Cost, Insurance, and Freight (FedEx), `CIP` CIP - Carriage and Insurance Paid To (FedEx), `CPT` CPT - Carriage Paid To, `DAF` DAF - Delivered at Frontier, `DDP` DDP - Delivered Duty Paid (FedEx), `DDU` DDU - Delivered Duty Unpaid (FedEx), `DEQ` DEQ - Delivered Ex Quay, `DES` DES - Delivered Ex Ship, `DFOBD` Domestic FOB Destination, `EXW` EXW - Ex Works (FedEx), `FAS` FAS - Free Alongside Ship, `FCA` FCA - Free Carrier (FedEx), `FOB` FOB - Free on Board (FedEx) | [ADEMPIERE.M_INOUT.FOB](../../../source/data-model/m/m_inout.md) | `latest."fob"` |
| `ISALTERNATERETURNADDRESS` | `boolean` | not_null | [ADEMPIERE.M_INOUT.ISALTERNATERETURNADDRESS](../../../source/data-model/m/m_inout.md) | `CASE latest."isalternatereturnaddress" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RETURNBPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_INOUT.RETURNBPARTNER_ID](../../../source/data-model/m/m_inout.md) | `latest."returnbpartner_id"` |
| `RETURNLOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_INOUT.RETURNLOCATION_ID](../../../source/data-model/m/m_inout.md) | `latest."returnlocation_id"` |
| `RETURNUSER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_INOUT.RETURNUSER_ID](../../../source/data-model/m/m_inout.md) | `latest."returnuser_id"` |
| `CREATELINESFROM` | `varchar` |  | [ADEMPIERE.M_INOUT.CREATELINESFROM](../../../source/data-model/m/m_inout.md) | `latest."createlinesfrom"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_INOUT_ID` | unique | primary-key | the source's primary key |
| `M_INOUT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_MINOUT |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_MINOUT |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_MINOUT |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL |
| `MOVEMENTTYPE` | not_null | not-null | the source column is NOT NULL |
| `MOVEMENTTYPE` | accepted values `C+` Customer Returns, `C-` Customer Shipment, `I+` Inventory In, `I-` Inventory Out, `M+` Movement To, `M-` Movement From, `P+` Production +, `P-` Production -, `V+` Vendor Receipts, `V-` Vendor Returns, `W+` Work Order +, `W-` Work Order - | code-list | the application model's list (code-declared; the dictionary can add values) |
| `MOVEMENTDATE` | not_null | not-null | the source column is NOT NULL |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MINOUT |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key VBPLOCATION_MINOUT |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MINOUT |
| `DELIVERYRULE` | not_null | not-null | the source column is NOT NULL |
| `DELIVERYRULE` | accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `FREIGHTCOSTRULE` | not_null | not-null | the source column is NOT NULL |
| `FREIGHTCOSTRULE` | accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DELIVERYVIARULE` | not_null | not-null | the source column is NOT NULL |
| `DELIVERYVIARULE` | accepted values `D` Delivery, `P` Pickup, `S` Shipper | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_MINOUT |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_MINOUT |
| `PRIORITYRULE` | not_null | not-null | the source column is NOT NULL |
| `PRIORITYRULE` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | code-list | the application model's list (code-declared; the dictionary can add values) |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_MINOUT |
| `SENDEMAIL` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_MINOUT |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_SR_MINOUT |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_MINOUT |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_MINOUT |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_MINOUT |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_MINOUT |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_MINOUT |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER2_MINOUT |
| `ISINTRANSIT` | not_null | not-null | the source column is NOT NULL |
| `REF_INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_REF |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `ISINDISPUTE` | not_null | not-null | the source column is NOT NULL |
| `M_RMA_ID` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | foreign-key | foreign key MRMA_MINOUT |
| `REVERSAL_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key REVERSAL_MINOUT |
| `DROPSHIP_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key DROPSHIPBPARTNER_MINOUT |
| `DROPSHIP_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key DROPSHIPLOCATION_MINOUT |
| `DROPSHIP_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key DROPSHIPUSER_MINOUT |
| `FREIGHTCHARGES` | accepted values `A_Col` Collect, `B_3P` 3rd Party, `C_Con` Consignee, `D_PP` Prepaid, `E_PPB` Prepaid and Bill | code-list | the application model's list (code-declared; the dictionary can add values) |
| `INSURANCE` | accepted values `1` Insure, `2` Do Not Insure | code-list | the application model's list (code-declared; the dictionary can add values) |
| `FOB` | accepted values `A_DFOBO` FOB Origin, `B_EXW` Ex Works, `CFR` CFR - Cost and Freight, `CIF` CIF - Cost, Insurance, and Freight (FedEx), `CIP` CIP - Carriage and Insurance Paid To (FedEx), `CPT` CPT - Carriage Paid To, `DAF` DAF - Delivered at Frontier, `DDP` DDP - Delivered Duty Paid (FedEx), `DDU` DDU - Delivered Duty Unpaid (FedEx), `DEQ` DEQ - Delivered Ex Quay, `DES` DES - Delivered Ex Ship, `DFOBD` Domestic FOB Destination, `EXW` EXW - Ex Works (FedEx), `FAS` FAS - Free Alongside Ship, `FCA` FCA - Free Carrier (FedEx), `FOB` FOB - Free on Board (FedEx) | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISALTERNATERETURNADDRESS` | not_null | not-null | the source column is NOT NULL |
| `RETURNBPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key RETURNBPARTNER_MINOUT |
| `RETURNLOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key RETURNLOCATION_MINOUT |
| `RETURNUSER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key RETURNUSER_MINOUT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_INOUT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_INOUT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_INOUT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_INOUT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    "DOCUMENTNO",
    "DOCACTION",
    "DOCSTATUS",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_DOCTYPE_ID",
    "DESCRIPTION",
    "C_ORDER_ID",
    "DATEORDERED",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    "MOVEMENTTYPE",
    "MOVEMENTDATE",
    "DATEACCT",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "M_WAREHOUSE_ID",
    "POREFERENCE",
    "DELIVERYRULE",
    "FREIGHTCOSTRULE",
    "FREIGHTAMT",
    "DELIVERYVIARULE",
    "M_SHIPPER_ID",
    "C_CHARGE_ID",
    "CHARGEAMT",
    "PRIORITYRULE",
    "DATEPRINTED",
    "C_INVOICE_ID",
    case "CREATEFROM" when 'Y' then true when 'N' then false end as "CREATEFROM",
    case "GENERATETO" when 'Y' then true when 'N' then false end as "GENERATETO",
    case "SENDEMAIL" when 'Y' then true when 'N' then false end as "SENDEMAIL",
    "AD_USER_ID",
    "SALESREP_ID",
    "NOPACKAGES",
    "PICKDATE",
    "SHIPDATE",
    "TRACKINGNO",
    "AD_ORGTRX_ID",
    "C_PROJECT_ID",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    "DATERECEIVED",
    case "ISINTRANSIT" when 'Y' then true when 'N' then false end as "ISINTRANSIT",
    "REF_INOUT_ID",
    "CREATECONFIRM",
    "CREATEPACKAGE",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "ISINDISPUTE" when 'Y' then true when 'N' then false end as "ISINDISPUTE",
    "VOLUME",
    "WEIGHT",
    "M_RMA_ID",
    "REVERSAL_ID",
    case "ISDROPSHIP" when 'Y' then true when 'N' then false end as "ISDROPSHIP",
    "DROPSHIP_BPARTNER_ID",
    "DROPSHIP_LOCATION_ID",
    "DROPSHIP_USER_ID",
    "PROCESSEDON",
    "M_INOUT_UU",
    "FREIGHTCHARGES",
    "SHIPPERACCOUNT",
    "INSURANCE",
    "FOB",
    case "ISALTERNATERETURNADDRESS" when 'Y' then true when 'N' then false end as "ISALTERNATERETURNADDRESS",
    "RETURNBPARTNER_ID",
    "RETURNLOCATION_ID",
    "RETURNUSER_ID",
    "CREATELINESFROM",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
