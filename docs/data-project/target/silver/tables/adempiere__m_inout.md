---
title: "ADEMPIERE__M_INOUT"
order: 843
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.520bc9
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_INOUT

Shipment & Customer Returns, Receipts & Vendor Returns

|  |  |
|---|---|
| Source | [ADEMPIERE.M_INOUT](../../../source/tables/adempiere.m_inout.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_INOUT` |
| Relation | `silver_ADEMPIERE.M_INOUT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_INOUT.sql` |
| Materialized | table |
| Key | M_INOUT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_INOUT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_INOUT.M_INOUT_ID](../../../source/tables/adempiere.m_inout.md) | `latest."m_inout_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_INOUT.AD_CLIENT_ID](../../../source/tables/adempiere.m_inout.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_INOUT.AD_ORG_ID](../../../source/tables/adempiere.m_inout.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_INOUT.ISACTIVE](../../../source/tables/adempiere.m_inout.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_INOUT.CREATED](../../../source/tables/adempiere.m_inout.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_INOUT.CREATEDBY](../../../source/tables/adempiere.m_inout.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_INOUT.UPDATED](../../../source/tables/adempiere.m_inout.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_INOUT.UPDATEDBY](../../../source/tables/adempiere.m_inout.md) | `latest."updatedby"` |
| `ISSOTRX` | `boolean` |  | not_null | [ADEMPIERE.M_INOUT.ISSOTRX](../../../source/tables/adempiere.m_inout.md) | `CASE latest."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.M_INOUT.DOCUMENTNO](../../../source/tables/adempiere.m_inout.md) | `latest."documentno"` |
| `DOCACTION` | `varchar` |  | not_null, accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | [ADEMPIERE.M_INOUT.DOCACTION](../../../source/tables/adempiere.m_inout.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` |  | not_null, accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | [ADEMPIERE.M_INOUT.DOCSTATUS](../../../source/tables/adempiere.m_inout.md) | `latest."docstatus"` |
| `POSTED` | `boolean` |  | not_null | [ADEMPIERE.M_INOUT.POSTED](../../../source/tables/adempiere.m_inout.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.M_INOUT.PROCESSING](../../../source/tables/adempiere.m_inout.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_INOUT.PROCESSED](../../../source/tables/adempiere.m_inout.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DOCTYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.M_INOUT.C_DOCTYPE_ID](../../../source/tables/adempiere.m_inout.md) | `latest."c_doctype_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_INOUT.DESCRIPTION](../../../source/tables/adempiere.m_inout.md) | `latest."description"` |
| `C_ORDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.M_INOUT.C_ORDER_ID](../../../source/tables/adempiere.m_inout.md) | `latest."c_order_id"` |
| `DATEORDERED` | `timestamp(6)` |  |  | [ADEMPIERE.M_INOUT.DATEORDERED](../../../source/tables/adempiere.m_inout.md) | `latest."dateordered"` |
| `ISPRINTED` | `boolean` |  | not_null | [ADEMPIERE.M_INOUT.ISPRINTED](../../../source/tables/adempiere.m_inout.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MOVEMENTTYPE` | `varchar` |  | not_null, accepted_values ['C+', 'C-', 'I+', 'I-', 'M+', 'M-', 'P+', 'P-', 'V+', 'V-', 'W+', 'W-'] | [ADEMPIERE.M_INOUT.MOVEMENTTYPE](../../../source/tables/adempiere.m_inout.md) | `latest."movementtype"` |
| `MOVEMENTDATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_INOUT.MOVEMENTDATE](../../../source/tables/adempiere.m_inout.md) | `latest."movementdate"` |
| `DATEACCT` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_INOUT.DATEACCT](../../../source/tables/adempiere.m_inout.md) | `latest."dateacct"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_INOUT.C_BPARTNER_ID](../../../source/tables/adempiere.m_inout.md) | `latest."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_INOUT.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.m_inout.md) | `latest."c_bpartner_location_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_INOUT.M_WAREHOUSE_ID](../../../source/tables/adempiere.m_inout.md) | `latest."m_warehouse_id"` |
| `POREFERENCE` | `varchar` |  |  | [ADEMPIERE.M_INOUT.POREFERENCE](../../../source/tables/adempiere.m_inout.md) | `latest."poreference"` |
| `DELIVERYRULE` | `varchar` |  | not_null, accepted_values ['A', 'F', 'L', 'M', 'O', 'R'] | [ADEMPIERE.M_INOUT.DELIVERYRULE](../../../source/tables/adempiere.m_inout.md) | `latest."deliveryrule"` |
| `FREIGHTCOSTRULE` | `varchar` |  | not_null, accepted_values ['C', 'F', 'I', 'L', 'U'] | [ADEMPIERE.M_INOUT.FREIGHTCOSTRULE](../../../source/tables/adempiere.m_inout.md) | `latest."freightcostrule"` |
| `FREIGHTAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.M_INOUT.FREIGHTAMT](../../../source/tables/adempiere.m_inout.md) | `latest."freightamt"` |
| `DELIVERYVIARULE` | `varchar` |  | not_null, accepted_values ['D', 'P', 'S'] | [ADEMPIERE.M_INOUT.DELIVERYVIARULE](../../../source/tables/adempiere.m_inout.md) | `latest."deliveryviarule"` |
| `M_SHIPPER_ID` | `bigint` |  | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.M_INOUT.M_SHIPPER_ID](../../../source/tables/adempiere.m_inout.md) | `latest."m_shipper_id"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.M_INOUT.C_CHARGE_ID](../../../source/tables/adempiere.m_inout.md) | `latest."c_charge_id"` |
| `CHARGEAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.M_INOUT.CHARGEAMT](../../../source/tables/adempiere.m_inout.md) | `latest."chargeamt"` |
| `PRIORITYRULE` | `varchar` |  | not_null, accepted_values ['1', '3', '5', '7', '9'] | [ADEMPIERE.M_INOUT.PRIORITYRULE](../../../source/tables/adempiere.m_inout.md) | `latest."priorityrule"` |
| `DATEPRINTED` | `timestamp(6)` |  |  | [ADEMPIERE.M_INOUT.DATEPRINTED](../../../source/tables/adempiere.m_inout.md) | `latest."dateprinted"` |
| `C_INVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.M_INOUT.C_INVOICE_ID](../../../source/tables/adempiere.m_inout.md) | `latest."c_invoice_id"` |
| `CREATEFROM` | `boolean` |  |  | [ADEMPIERE.M_INOUT.CREATEFROM](../../../source/tables/adempiere.m_inout.md) | `CASE latest."createfrom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `GENERATETO` | `boolean` |  |  | [ADEMPIERE.M_INOUT.GENERATETO](../../../source/tables/adempiere.m_inout.md) | `CASE latest."generateto" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SENDEMAIL` | `boolean` |  | not_null | [ADEMPIERE.M_INOUT.SENDEMAIL](../../../source/tables/adempiere.m_inout.md) | `CASE latest."sendemail" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_INOUT.AD_USER_ID](../../../source/tables/adempiere.m_inout.md) | `latest."ad_user_id"` |
| `SALESREP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_INOUT.SALESREP_ID](../../../source/tables/adempiere.m_inout.md) | `latest."salesrep_id"` |
| `NOPACKAGES` | `bigint` |  |  | [ADEMPIERE.M_INOUT.NOPACKAGES](../../../source/tables/adempiere.m_inout.md) | `latest."nopackages"` |
| `PICKDATE` | `timestamp(6)` |  |  | [ADEMPIERE.M_INOUT.PICKDATE](../../../source/tables/adempiere.m_inout.md) | `latest."pickdate"` |
| `SHIPDATE` | `timestamp(6)` |  |  | [ADEMPIERE.M_INOUT.SHIPDATE](../../../source/tables/adempiere.m_inout.md) | `latest."shipdate"` |
| `TRACKINGNO` | `varchar` |  |  | [ADEMPIERE.M_INOUT.TRACKINGNO](../../../source/tables/adempiere.m_inout.md) | `latest."trackingno"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_INOUT.AD_ORGTRX_ID](../../../source/tables/adempiere.m_inout.md) | `latest."ad_orgtrx_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.M_INOUT.C_PROJECT_ID](../../../source/tables/adempiere.m_inout.md) | `latest."c_project_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.M_INOUT.C_CAMPAIGN_ID](../../../source/tables/adempiere.m_inout.md) | `latest."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.M_INOUT.C_ACTIVITY_ID](../../../source/tables/adempiere.m_inout.md) | `latest."c_activity_id"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_INOUT.USER1_ID](../../../source/tables/adempiere.m_inout.md) | `latest."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_INOUT.USER2_ID](../../../source/tables/adempiere.m_inout.md) | `latest."user2_id"` |
| `DATERECEIVED` | `timestamp(6)` |  |  | [ADEMPIERE.M_INOUT.DATERECEIVED](../../../source/tables/adempiere.m_inout.md) | `latest."datereceived"` |
| `ISINTRANSIT` | `boolean` |  | not_null | [ADEMPIERE.M_INOUT.ISINTRANSIT](../../../source/tables/adempiere.m_inout.md) | `CASE latest."isintransit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REF_INOUT_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.M_INOUT.REF_INOUT_ID](../../../source/tables/adempiere.m_inout.md) | `latest."ref_inout_id"` |
| `CREATECONFIRM` | `varchar` |  |  | [ADEMPIERE.M_INOUT.CREATECONFIRM](../../../source/tables/adempiere.m_inout.md) | `latest."createconfirm"` |
| `CREATEPACKAGE` | `varchar` |  |  | [ADEMPIERE.M_INOUT.CREATEPACKAGE](../../../source/tables/adempiere.m_inout.md) | `latest."createpackage"` |
| `ISAPPROVED` | `boolean` |  | not_null | [ADEMPIERE.M_INOUT.ISAPPROVED](../../../source/tables/adempiere.m_inout.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINDISPUTE` | `boolean` |  | not_null | [ADEMPIERE.M_INOUT.ISINDISPUTE](../../../source/tables/adempiere.m_inout.md) | `CASE latest."isindispute" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VOLUME` | `decimal(38,10)` |  |  | [ADEMPIERE.M_INOUT.VOLUME](../../../source/tables/adempiere.m_inout.md) | `latest."volume"` |
| `WEIGHT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_INOUT.WEIGHT](../../../source/tables/adempiere.m_inout.md) | `latest."weight"` |
| `M_RMA_ID` | `bigint` |  | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | [ADEMPIERE.M_INOUT.M_RMA_ID](../../../source/tables/adempiere.m_inout.md) | `latest."m_rma_id"` |
| `REVERSAL_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.M_INOUT.REVERSAL_ID](../../../source/tables/adempiere.m_inout.md) | `latest."reversal_id"` |
| `ISDROPSHIP` | `boolean` |  |  | [ADEMPIERE.M_INOUT.ISDROPSHIP](../../../source/tables/adempiere.m_inout.md) | `CASE latest."isdropship" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DROPSHIP_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_INOUT.DROPSHIP_BPARTNER_ID](../../../source/tables/adempiere.m_inout.md) | `latest."dropship_bpartner_id"` |
| `DROPSHIP_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_INOUT.DROPSHIP_LOCATION_ID](../../../source/tables/adempiere.m_inout.md) | `latest."dropship_location_id"` |
| `DROPSHIP_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_INOUT.DROPSHIP_USER_ID](../../../source/tables/adempiere.m_inout.md) | `latest."dropship_user_id"` |
| `PROCESSEDON` | `decimal(38,0)` |  |  | [ADEMPIERE.M_INOUT.PROCESSEDON](../../../source/tables/adempiere.m_inout.md) | `latest."processedon"` |
| `M_INOUT_UU` | `varchar` |  |  | [ADEMPIERE.M_INOUT.M_INOUT_UU](../../../source/tables/adempiere.m_inout.md) | `latest."m_inout_uu"` |
| `FREIGHTCHARGES` | `varchar` |  | accepted_values ['A_Col', 'B_3P', 'C_Con', 'D_PP', 'E_PPB'] | [ADEMPIERE.M_INOUT.FREIGHTCHARGES](../../../source/tables/adempiere.m_inout.md) | `latest."freightcharges"` |
| `SHIPPERACCOUNT` | `varchar` |  |  | [ADEMPIERE.M_INOUT.SHIPPERACCOUNT](../../../source/tables/adempiere.m_inout.md) | `latest."shipperaccount"` |
| `INSURANCE` | `varchar` |  | accepted_values ['1', '2'] | [ADEMPIERE.M_INOUT.INSURANCE](../../../source/tables/adempiere.m_inout.md) | `latest."insurance"` |
| `FOB` | `varchar` |  | accepted_values ['A_DFOBO', 'B_EXW', 'CFR', 'CIF', 'CIP', 'CPT', 'DAF', 'DDP', 'DDU', 'DEQ', 'DES', 'DFOBD', 'EXW', 'FAS', 'FCA', 'FOB'] | [ADEMPIERE.M_INOUT.FOB](../../../source/tables/adempiere.m_inout.md) | `latest."fob"` |
| `ISALTERNATERETURNADDRESS` | `boolean` |  | not_null | [ADEMPIERE.M_INOUT.ISALTERNATERETURNADDRESS](../../../source/tables/adempiere.m_inout.md) | `CASE latest."isalternatereturnaddress" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RETURNBPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_INOUT.RETURNBPARTNER_ID](../../../source/tables/adempiere.m_inout.md) | `latest."returnbpartner_id"` |
| `RETURNLOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_INOUT.RETURNLOCATION_ID](../../../source/tables/adempiere.m_inout.md) | `latest."returnlocation_id"` |
| `RETURNUSER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_INOUT.RETURNUSER_ID](../../../source/tables/adempiere.m_inout.md) | `latest."returnuser_id"` |
| `CREATELINESFROM` | `varchar` |  |  | [ADEMPIERE.M_INOUT.CREATELINESFROM](../../../source/tables/adempiere.m_inout.md) | `latest."createlinesfrom"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_INOUT_ID` | unique | primary-key | the source's primary key | — |
| `M_INOUT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_MINOUT | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL | — |
| `DOCSTATUS` | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `POSTED` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_MINOUT | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_MINOUT | — |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL | — |
| `MOVEMENTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `MOVEMENTTYPE` | accepted_values ['C+', 'C-', 'I+', 'I-', 'M+', 'M-', 'P+', 'P-', 'V+', 'V-', 'W+', 'W-'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `MOVEMENTDATE` | not_null | not-null | the source column is NOT NULL | — |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MINOUT | — |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key VBPLOCATION_MINOUT | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MINOUT | — |
| `DELIVERYRULE` | not_null | not-null | the source column is NOT NULL | — |
| `DELIVERYRULE` | accepted_values ['A', 'F', 'L', 'M', 'O', 'R'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `FREIGHTCOSTRULE` | not_null | not-null | the source column is NOT NULL | — |
| `FREIGHTCOSTRULE` | accepted_values ['C', 'F', 'I', 'L', 'U'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DELIVERYVIARULE` | not_null | not-null | the source column is NOT NULL | — |
| `DELIVERYVIARULE` | accepted_values ['D', 'P', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_MINOUT | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_MINOUT | — |
| `PRIORITYRULE` | not_null | not-null | the source column is NOT NULL | — |
| `PRIORITYRULE` | accepted_values ['1', '3', '5', '7', '9'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_MINOUT | — |
| `SENDEMAIL` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_MINOUT | — |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_SR_MINOUT | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_MINOUT | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_MINOUT | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_MINOUT | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_MINOUT | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_MINOUT | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER2_MINOUT | — |
| `ISINTRANSIT` | not_null | not-null | the source column is NOT NULL | — |
| `REF_INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_REF | — |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL | — |
| `ISINDISPUTE` | not_null | not-null | the source column is NOT NULL | — |
| `M_RMA_ID` | relationships → ADEMPIERE__M_RMA."M_RMA_ID" | foreign-key | foreign key MRMA_MINOUT | — |
| `REVERSAL_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key REVERSAL_MINOUT | — |
| `DROPSHIP_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key DROPSHIPBPARTNER_MINOUT | — |
| `DROPSHIP_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key DROPSHIPLOCATION_MINOUT | — |
| `DROPSHIP_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key DROPSHIPUSER_MINOUT | — |
| `FREIGHTCHARGES` | accepted_values ['A_Col', 'B_3P', 'C_Con', 'D_PP', 'E_PPB'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `INSURANCE` | accepted_values ['1', '2'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `FOB` | accepted_values ['A_DFOBO', 'B_EXW', 'CFR', 'CIF', 'CIP', 'CPT', 'DAF', 'DDP', 'DDU', 'DEQ', 'DES', 'DFOBD', 'EXW', 'FAS', 'FCA', 'FOB'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISALTERNATERETURNADDRESS` | not_null | not-null | the source column is NOT NULL | — |
| `RETURNBPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key RETURNBPARTNER_MINOUT | — |
| `RETURNLOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key RETURNLOCATION_MINOUT | — |
| `RETURNUSER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key RETURNUSER_MINOUT | — |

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
