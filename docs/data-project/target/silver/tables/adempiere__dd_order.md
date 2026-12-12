---
title: "ADEMPIERE__DD_ORDER"
order: 743
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4772e1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__DD_ORDER

The silver table `silver_ADEMPIERE.DD_ORDER` holds the source table `ADEMPIERE.DD_ORDER` cleaned and typed for use: 64 column(s) checked by 53 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.DD_ORDER](../../../source/data-model/dd/dd_order.md) |
| Bronze | `bronze_idem_ADEMPIERE.DD_ORDER` |
| Relation | `silver_ADEMPIERE.DD_ORDER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__DD_ORDER.sql` |
| Materialized | table |
| Key | DD_ORDER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.DD_ORDER.DOCUMENTNO](../../../source/data-model/dd/dd_order.md) | `latest."documentno"` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.DD_ORDER.AD_ORGTRX_ID](../../../source/data-model/dd/dd_order.md) | `latest."ad_orgtrx_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.DD_ORDER.AD_ORG_ID](../../../source/data-model/dd/dd_order.md) | `latest."ad_org_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.DD_ORDER.AD_USER_ID](../../../source/data-model/dd/dd_order.md) | `latest."ad_user_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.DD_ORDER.C_ACTIVITY_ID](../../../source/data-model/dd/dd_order.md) | `latest."c_activity_id"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.DD_ORDER.C_BPARTNER_ID](../../../source/data-model/dd/dd_order.md) | `latest."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.DD_ORDER.C_BPARTNER_LOCATION_ID](../../../source/data-model/dd/dd_order.md) | `latest."c_bpartner_location_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.DD_ORDER.C_CAMPAIGN_ID](../../../source/data-model/dd/dd_order.md) | `latest."c_campaign_id"` |
| `C_CHARGE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.DD_ORDER.C_CHARGE_ID](../../../source/data-model/dd/dd_order.md) | `latest."c_charge_id"` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.DD_ORDER.C_DOCTYPE_ID](../../../source/data-model/dd/dd_order.md) | `latest."c_doctype_id"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.DD_ORDER.C_INVOICE_ID](../../../source/data-model/dd/dd_order.md) | `latest."c_invoice_id"` |
| `C_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.DD_ORDER.C_ORDER_ID](../../../source/data-model/dd/dd_order.md) | `latest."c_order_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.DD_ORDER.C_PROJECT_ID](../../../source/data-model/dd/dd_order.md) | `latest."c_project_id"` |
| `CHARGEAMT` | `decimal(38,10)` |  | [ADEMPIERE.DD_ORDER.CHARGEAMT](../../../source/data-model/dd/dd_order.md) | `latest."chargeamt"` |
| `CREATECONFIRM` | `varchar` |  | [ADEMPIERE.DD_ORDER.CREATECONFIRM](../../../source/data-model/dd/dd_order.md) | `latest."createconfirm"` |
| `CREATEFROM` | `varchar` |  | [ADEMPIERE.DD_ORDER.CREATEFROM](../../../source/data-model/dd/dd_order.md) | `latest."createfrom"` |
| `CREATEPACKAGE` | `varchar` |  | [ADEMPIERE.DD_ORDER.CREATEPACKAGE](../../../source/data-model/dd/dd_order.md) | `latest."createpackage"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.DD_ORDER.CREATED](../../../source/data-model/dd/dd_order.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.DD_ORDER.CREATEDBY](../../../source/data-model/dd/dd_order.md) | `latest."createdby"` |
| `DD_ORDER_ID` | `bigint` | unique, not_null | [ADEMPIERE.DD_ORDER.DD_ORDER_ID](../../../source/data-model/dd/dd_order.md) | `latest."dd_order_id"` |
| `DATEORDERED` | `timestamp(6)` | not_null | [ADEMPIERE.DD_ORDER.DATEORDERED](../../../source/data-model/dd/dd_order.md) | `latest."dateordered"` |
| `DATEPRINTED` | `timestamp(6)` |  | [ADEMPIERE.DD_ORDER.DATEPRINTED](../../../source/data-model/dd/dd_order.md) | `latest."dateprinted"` |
| `DATEPROMISED` | `timestamp(6)` | not_null | [ADEMPIERE.DD_ORDER.DATEPROMISED](../../../source/data-model/dd/dd_order.md) | `latest."datepromised"` |
| `DATERECEIVED` | `timestamp(6)` |  | [ADEMPIERE.DD_ORDER.DATERECEIVED](../../../source/data-model/dd/dd_order.md) | `latest."datereceived"` |
| `DELIVERYRULE` | `varchar` | not_null, accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment | [ADEMPIERE.DD_ORDER.DELIVERYRULE](../../../source/data-model/dd/dd_order.md) | `latest."deliveryrule"` |
| `DELIVERYVIARULE` | `varchar` | not_null, accepted values `D` Delivery, `P` Pickup, `S` Shipper | [ADEMPIERE.DD_ORDER.DELIVERYVIARULE](../../../source/data-model/dd/dd_order.md) | `latest."deliveryviarule"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.DD_ORDER.DESCRIPTION](../../../source/data-model/dd/dd_order.md) | `latest."description"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.DD_ORDER.DOCACTION](../../../source/data-model/dd/dd_order.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.DD_ORDER.DOCSTATUS](../../../source/data-model/dd/dd_order.md) | `latest."docstatus"` |
| `FREIGHTAMT` | `decimal(38,10)` |  | [ADEMPIERE.DD_ORDER.FREIGHTAMT](../../../source/data-model/dd/dd_order.md) | `latest."freightamt"` |
| `FREIGHTCOSTRULE` | `varchar` | not_null, accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account | [ADEMPIERE.DD_ORDER.FREIGHTCOSTRULE](../../../source/data-model/dd/dd_order.md) | `latest."freightcostrule"` |
| `GENERATETO` | `varchar` |  | [ADEMPIERE.DD_ORDER.GENERATETO](../../../source/data-model/dd/dd_order.md) | `latest."generateto"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.DD_ORDER.ISACTIVE](../../../source/data-model/dd/dd_order.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.DD_ORDER.ISAPPROVED](../../../source/data-model/dd/dd_order.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDELIVERED` | `boolean` |  | [ADEMPIERE.DD_ORDER.ISDELIVERED](../../../source/data-model/dd/dd_order.md) | `CASE latest."isdelivered" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDROPSHIP` | `boolean` |  | [ADEMPIERE.DD_ORDER.ISDROPSHIP](../../../source/data-model/dd/dd_order.md) | `CASE latest."isdropship" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINDISPUTE` | `boolean` | not_null | [ADEMPIERE.DD_ORDER.ISINDISPUTE](../../../source/data-model/dd/dd_order.md) | `CASE latest."isindispute" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINTRANSIT` | `boolean` | not_null | [ADEMPIERE.DD_ORDER.ISINTRANSIT](../../../source/data-model/dd/dd_order.md) | `CASE latest."isintransit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRINTED` | `boolean` | not_null | [ADEMPIERE.DD_ORDER.ISPRINTED](../../../source/data-model/dd/dd_order.md) | `CASE latest."isprinted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSOTRX` | `boolean` | not_null | [ADEMPIERE.DD_ORDER.ISSOTRX](../../../source/data-model/dd/dd_order.md) | `CASE latest."issotrx" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELECTED` | `boolean` |  | [ADEMPIERE.DD_ORDER.ISSELECTED](../../../source/data-model/dd/dd_order.md) | `CASE latest."isselected" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_SHIPPER_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.DD_ORDER.M_SHIPPER_ID](../../../source/data-model/dd/dd_order.md) | `latest."m_shipper_id"` |
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.DD_ORDER.M_WAREHOUSE_ID](../../../source/data-model/dd/dd_order.md) | `latest."m_warehouse_id"` |
| `NOPACKAGES` | `bigint` |  | [ADEMPIERE.DD_ORDER.NOPACKAGES](../../../source/data-model/dd/dd_order.md) | `latest."nopackages"` |
| `POREFERENCE` | `varchar` |  | [ADEMPIERE.DD_ORDER.POREFERENCE](../../../source/data-model/dd/dd_order.md) | `latest."poreference"` |
| `PICKDATE` | `timestamp(6)` |  | [ADEMPIERE.DD_ORDER.PICKDATE](../../../source/data-model/dd/dd_order.md) | `latest."pickdate"` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.DD_ORDER.POSTED](../../../source/data-model/dd/dd_order.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PRIORITYRULE` | `varchar` | not_null, accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | [ADEMPIERE.DD_ORDER.PRIORITYRULE](../../../source/data-model/dd/dd_order.md) | `latest."priorityrule"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.DD_ORDER.PROCESSED](../../../source/data-model/dd/dd_order.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.DD_ORDER.PROCESSING](../../../source/data-model/dd/dd_order.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REF_ORDER_ID` | `bigint` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.DD_ORDER.REF_ORDER_ID](../../../source/data-model/dd/dd_order.md) | `latest."ref_order_id"` |
| `SALESREP_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.DD_ORDER.SALESREP_ID](../../../source/data-model/dd/dd_order.md) | `latest."salesrep_id"` |
| `SENDEMAIL` | `boolean` | not_null | [ADEMPIERE.DD_ORDER.SENDEMAIL](../../../source/data-model/dd/dd_order.md) | `CASE latest."sendemail" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SHIPDATE` | `timestamp(6)` |  | [ADEMPIERE.DD_ORDER.SHIPDATE](../../../source/data-model/dd/dd_order.md) | `latest."shipdate"` |
| `TRACKINGNO` | `varchar` |  | [ADEMPIERE.DD_ORDER.TRACKINGNO](../../../source/data-model/dd/dd_order.md) | `latest."trackingno"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.DD_ORDER.UPDATED](../../../source/data-model/dd/dd_order.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.DD_ORDER.UPDATEDBY](../../../source/data-model/dd/dd_order.md) | `latest."updatedby"` |
| `USER1_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.DD_ORDER.USER1_ID](../../../source/data-model/dd/dd_order.md) | `latest."user1_id"` |
| `USER2_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.DD_ORDER.USER2_ID](../../../source/data-model/dd/dd_order.md) | `latest."user2_id"` |
| `VOLUME` | `decimal(38,10)` |  | [ADEMPIERE.DD_ORDER.VOLUME](../../../source/data-model/dd/dd_order.md) | `latest."volume"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.DD_ORDER.AD_CLIENT_ID](../../../source/data-model/dd/dd_order.md) | `latest."ad_client_id"` |
| `WEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.DD_ORDER.WEIGHT](../../../source/data-model/dd/dd_order.md) | `latest."weight"` |
| `PROCESSEDON` | `decimal(38,10)` |  | [ADEMPIERE.DD_ORDER.PROCESSEDON](../../../source/data-model/dd/dd_order.md) | `latest."processedon"` |
| `DD_ORDER_UU` | `varchar` |  | [ADEMPIERE.DD_ORDER.DD_ORDER_UU](../../../source/data-model/dd/dd_order.md) | `latest."dd_order_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_DDORDER |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_DDORDER |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_DDORDER |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_DDORDER |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_DDORDER |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_DDORDER |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_DDORDER |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_DDORDER |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_DDORDER |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_DDORDER |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_DDORDER |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DD_ORDER_ID` | unique | primary-key | the source's primary key |
| `DD_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `DATEORDERED` | not_null | not-null | the source column is NOT NULL |
| `DATEPROMISED` | not_null | not-null | the source column is NOT NULL |
| `DELIVERYRULE` | not_null | not-null | the source column is NOT NULL |
| `DELIVERYRULE` | accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DELIVERYVIARULE` | not_null | not-null | the source column is NOT NULL |
| `DELIVERYVIARULE` | accepted values `D` Delivery, `P` Pickup, `S` Shipper | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `FREIGHTCOSTRULE` | not_null | not-null | the source column is NOT NULL |
| `FREIGHTCOSTRULE` | accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `ISINDISPUTE` | not_null | not-null | the source column is NOT NULL |
| `ISINTRANSIT` | not_null | not-null | the source column is NOT NULL |
| `ISPRINTED` | not_null | not-null | the source column is NOT NULL |
| `ISSOTRX` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_DDORDER |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_DDORDER |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `PRIORITYRULE` | not_null | not-null | the source column is NOT NULL |
| `PRIORITYRULE` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `REF_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key REFORDER_DDORDER |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_DDORDER |
| `SENDEMAIL` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER1_DDORDER |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER2_DDORDER |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='DD_ORDER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'DD_ORDER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "DD_ORDER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "DOCUMENTNO",
    "AD_ORGTRX_ID",
    "AD_ORG_ID",
    "AD_USER_ID",
    "C_ACTIVITY_ID",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "C_CAMPAIGN_ID",
    "C_CHARGE_ID",
    "C_DOCTYPE_ID",
    "C_INVOICE_ID",
    "C_ORDER_ID",
    "C_PROJECT_ID",
    "CHARGEAMT",
    "CREATECONFIRM",
    "CREATEFROM",
    "CREATEPACKAGE",
    "CREATED",
    "CREATEDBY",
    "DD_ORDER_ID",
    "DATEORDERED",
    "DATEPRINTED",
    "DATEPROMISED",
    "DATERECEIVED",
    "DELIVERYRULE",
    "DELIVERYVIARULE",
    "DESCRIPTION",
    "DOCACTION",
    "DOCSTATUS",
    "FREIGHTAMT",
    "FREIGHTCOSTRULE",
    "GENERATETO",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    case "ISDELIVERED" when 'Y' then true when 'N' then false end as "ISDELIVERED",
    case "ISDROPSHIP" when 'Y' then true when 'N' then false end as "ISDROPSHIP",
    case "ISINDISPUTE" when 'Y' then true when 'N' then false end as "ISINDISPUTE",
    case "ISINTRANSIT" when 'Y' then true when 'N' then false end as "ISINTRANSIT",
    case "ISPRINTED" when 'Y' then true when 'N' then false end as "ISPRINTED",
    case "ISSOTRX" when 'Y' then true when 'N' then false end as "ISSOTRX",
    case "ISSELECTED" when 'Y' then true when 'N' then false end as "ISSELECTED",
    "M_SHIPPER_ID",
    "M_WAREHOUSE_ID",
    "NOPACKAGES",
    "POREFERENCE",
    "PICKDATE",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "PRIORITYRULE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "REF_ORDER_ID",
    "SALESREP_ID",
    case "SENDEMAIL" when 'Y' then true when 'N' then false end as "SENDEMAIL",
    "SHIPDATE",
    "TRACKINGNO",
    "UPDATED",
    "UPDATEDBY",
    "USER1_ID",
    "USER2_ID",
    "VOLUME",
    "AD_CLIENT_ID",
    "WEIGHT",
    "PROCESSEDON",
    "DD_ORDER_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
