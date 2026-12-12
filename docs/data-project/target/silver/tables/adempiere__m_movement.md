---
title: "ADEMPIERE__M_MOVEMENT"
order: 858
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.fab325
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_MOVEMENT

The silver table `silver_ADEMPIERE.M_MOVEMENT` holds the source table `ADEMPIERE.M_MOVEMENT` cleaned and typed for use: 47 column(s) checked by 42 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Internal Inventory Movements

|  |  |
|---|---|
| Source | [ADEMPIERE.M_MOVEMENT](../../../source/data-model/m/m_movement.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_MOVEMENT` |
| Relation | `silver_ADEMPIERE.M_MOVEMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_MOVEMENT.sql` |
| Materialized | table |
| Key | M_MOVEMENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_MOVEMENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_MOVEMENT.M_MOVEMENT_ID](../../../source/data-model/m/m_movement.md) | `bronze."m_movement_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENT.AD_CLIENT_ID](../../../source/data-model/m/m_movement.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_MOVEMENT.AD_ORG_ID](../../../source/data-model/m/m_movement.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_MOVEMENT.ISACTIVE](../../../source/data-model/m/m_movement.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_MOVEMENT.CREATED](../../../source/data-model/m/m_movement.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENT.CREATEDBY](../../../source/data-model/m/m_movement.md) | `bronze."createdby"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_MOVEMENT.UPDATEDBY](../../../source/data-model/m/m_movement.md) | `bronze."updatedby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_MOVEMENT.UPDATED](../../../source/data-model/m/m_movement.md) | `bronze."updated"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.M_MOVEMENT.DOCUMENTNO](../../../source/data-model/m/m_movement.md) | `bronze."documentno"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_MOVEMENT.DESCRIPTION](../../../source/data-model/m/m_movement.md) | `bronze."description"` |
| `MOVEMENTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.M_MOVEMENT.MOVEMENTDATE](../../../source/data-model/m/m_movement.md) | `bronze."movementdate"` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.M_MOVEMENT.POSTED](../../../source/data-model/m/m_movement.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_MOVEMENT.PROCESSED](../../../source/data-model/m/m_movement.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.M_MOVEMENT.PROCESSING](../../../source/data-model/m/m_movement.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_ORGTRX_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_MOVEMENT.AD_ORGTRX_ID](../../../source/data-model/m/m_movement.md) | `bronze."ad_orgtrx_id"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.M_MOVEMENT.C_PROJECT_ID](../../../source/data-model/m/m_movement.md) | `bronze."c_project_id"` |
| `C_CAMPAIGN_ID` | `bigint` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.M_MOVEMENT.C_CAMPAIGN_ID](../../../source/data-model/m/m_movement.md) | `bronze."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.M_MOVEMENT.C_ACTIVITY_ID](../../../source/data-model/m/m_movement.md) | `bronze."c_activity_id"` |
| `USER1_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_MOVEMENT.USER1_ID](../../../source/data-model/m/m_movement.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_MOVEMENT.USER2_ID](../../../source/data-model/m/m_movement.md) | `bronze."user2_id"` |
| `DATERECEIVED` | `timestamp(6)` |  | [ADEMPIERE.M_MOVEMENT.DATERECEIVED](../../../source/data-model/m/m_movement.md) | `bronze."datereceived"` |
| `DOCACTION` | `varchar` | not_null, accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.M_MOVEMENT.DOCACTION](../../../source/data-model/m/m_movement.md) | `bronze."docaction"` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.M_MOVEMENT.DOCSTATUS](../../../source/data-model/m/m_movement.md) | `bronze."docstatus"` |
| `ISINTRANSIT` | `boolean` | not_null | [ADEMPIERE.M_MOVEMENT.ISINTRANSIT](../../../source/data-model/m/m_movement.md) | `CASE bronze."isintransit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_DOCTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.M_MOVEMENT.C_DOCTYPE_ID](../../../source/data-model/m/m_movement.md) | `bronze."c_doctype_id"` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.M_MOVEMENT.ISAPPROVED](../../../source/data-model/m/m_movement.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `APPROVALAMT` | `decimal(38,0)` |  | [ADEMPIERE.M_MOVEMENT.APPROVALAMT](../../../source/data-model/m/m_movement.md) | `bronze."approvalamt"` |
| `FREIGHTCOSTRULE` | `varchar` | accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account | [ADEMPIERE.M_MOVEMENT.FREIGHTCOSTRULE](../../../source/data-model/m/m_movement.md) | `bronze."freightcostrule"` |
| `M_SHIPPER_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.M_MOVEMENT.M_SHIPPER_ID](../../../source/data-model/m/m_movement.md) | `bronze."m_shipper_id"` |
| `PRIORITYRULE` | `varchar` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | [ADEMPIERE.M_MOVEMENT.PRIORITYRULE](../../../source/data-model/m/m_movement.md) | `bronze."priorityrule"` |
| `SALESREP_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_MOVEMENT.SALESREP_ID](../../../source/data-model/m/m_movement.md) | `bronze."salesrep_id"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_MOVEMENT.AD_USER_ID](../../../source/data-model/m/m_movement.md) | `bronze."ad_user_id"` |
| `C_BPARTNER_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.M_MOVEMENT.C_BPARTNER_ID](../../../source/data-model/m/m_movement.md) | `bronze."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_MOVEMENT.C_BPARTNER_LOCATION_ID](../../../source/data-model/m/m_movement.md) | `bronze."c_bpartner_location_id"` |
| `C_CHARGE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.M_MOVEMENT.C_CHARGE_ID](../../../source/data-model/m/m_movement.md) | `bronze."c_charge_id"` |
| `CHARGEAMT` | `decimal(38,10)` |  | [ADEMPIERE.M_MOVEMENT.CHARGEAMT](../../../source/data-model/m/m_movement.md) | `bronze."chargeamt"` |
| `CREATEFROM` | `varchar` |  | [ADEMPIERE.M_MOVEMENT.CREATEFROM](../../../source/data-model/m/m_movement.md) | `bronze."createfrom"` |
| `DD_ORDER_ID` | `bigint` | relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID" | [ADEMPIERE.M_MOVEMENT.DD_ORDER_ID](../../../source/data-model/m/m_movement.md) | `bronze."dd_order_id"` |
| `DELIVERYRULE` | `varchar` | accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment | [ADEMPIERE.M_MOVEMENT.DELIVERYRULE](../../../source/data-model/m/m_movement.md) | `bronze."deliveryrule"` |
| `DELIVERYVIARULE` | `varchar` | accepted values `D` Delivery, `P` Pickup, `S` Shipper | [ADEMPIERE.M_MOVEMENT.DELIVERYVIARULE](../../../source/data-model/m/m_movement.md) | `bronze."deliveryviarule"` |
| `FREIGHTAMT` | `decimal(38,10)` |  | [ADEMPIERE.M_MOVEMENT.FREIGHTAMT](../../../source/data-model/m/m_movement.md) | `bronze."freightamt"` |
| `REVERSAL_ID` | `bigint` | relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID" | [ADEMPIERE.M_MOVEMENT.REVERSAL_ID](../../../source/data-model/m/m_movement.md) | `bronze."reversal_id"` |
| `POREFERENCE` | `varchar` |  | [ADEMPIERE.M_MOVEMENT.POREFERENCE](../../../source/data-model/m/m_movement.md) | `bronze."poreference"` |
| `PROCESSEDON` | `decimal(38,0)` |  | [ADEMPIERE.M_MOVEMENT.PROCESSEDON](../../../source/data-model/m/m_movement.md) | `bronze."processedon"` |
| `M_MOVEMENT_UU` | `varchar` |  | [ADEMPIERE.M_MOVEMENT.M_MOVEMENT_UU](../../../source/data-model/m/m_movement.md) | `bronze."m_movement_uu"` |
| `M_WAREHOUSE_ID` | `bigint` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_MOVEMENT.M_WAREHOUSE_ID](../../../source/data-model/m/m_movement.md) | `bronze."m_warehouse_id"` |
| `M_WAREHOUSETO_ID` | `bigint` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_MOVEMENT.M_WAREHOUSETO_ID](../../../source/data-model/m/m_movement.md) | `bronze."m_warehouseto_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_MOVEMENT_ID` | unique | primary-key | the source's primary key |
| `M_MOVEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_MMOVEMENT |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `MOVEMENTDATE` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_MMOVEMENT |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_MMOVEMENT |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_MMOVEMENT |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_MMOVEMENT |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER1_MMOVE |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEUSER2_MMOVE |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISINTRANSIT` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_MMOVEMENT |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `FREIGHTCOSTRULE` | accepted values `C` Calculated, `F` Fix price, `I` Freight included, `L` Line, `U` Customer Account | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_MMOVEMENT |
| `PRIORITYRULE` | accepted values `1` Urgent, `3` High, `5` Medium, `7` Low, `9` Minor | code-list | the application model's list (code-declared; the dictionary can add values) |
| `SALESREP_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key SALESREP_MMOVEMENT |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_MMOVEMENT |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_MMOVEMENT |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_MMOVEMENT |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_MMOVEMENT |
| `DD_ORDER_ID` | relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID" | foreign-key | foreign key DDORDER_MMOVEMENT |
| `DELIVERYRULE` | accepted values `A` Availability, `F` Force, `L` Complete Line, `M` Manual, `O` Complete Order, `R` After Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DELIVERYVIARULE` | accepted values `D` Delivery, `P` Pickup, `S` Shipper | code-list | the application model's list (code-declared; the dictionary can add values) |
| `REVERSAL_ID` | relationships → ADEMPIERE__M_MOVEMENT."M_MOVEMENT_ID" | foreign-key | foreign key REVERSAL_MMOVEMENT |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MMOVEMENT |
| `M_WAREHOUSETO_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSETO_MMOVEMENT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_MOVEMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_MOVEMENT') }}
)

select
    "M_MOVEMENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATEDBY",
    "UPDATED",
    "DOCUMENTNO",
    "DESCRIPTION",
    "MOVEMENTDATE",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "AD_ORGTRX_ID",
    "C_PROJECT_ID",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    "DATERECEIVED",
    "DOCACTION",
    "DOCSTATUS",
    case "ISINTRANSIT" when 'Y' then true when 'N' then false end as "ISINTRANSIT",
    "C_DOCTYPE_ID",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "APPROVALAMT",
    "FREIGHTCOSTRULE",
    "M_SHIPPER_ID",
    "PRIORITYRULE",
    "SALESREP_ID",
    "AD_USER_ID",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "C_CHARGE_ID",
    "CHARGEAMT",
    "CREATEFROM",
    "DD_ORDER_ID",
    "DELIVERYRULE",
    "DELIVERYVIARULE",
    "FREIGHTAMT",
    "REVERSAL_ID",
    "POREFERENCE",
    "PROCESSEDON",
    "M_MOVEMENT_UU",
    "M_WAREHOUSE_ID",
    "M_WAREHOUSETO_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
