---
title: "ADEMPIERE__AD_CLIENTINFO"
order: 220
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.d0e2f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_CLIENTINFO

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_CLIENTINFO](../../../source/tables/adempiere.ad_clientinfo.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_CLIENTINFO` |
| Relation | `silver_ADEMPIERE.AD_CLIENTINFO` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_CLIENTINFO.sql` |
| Materialized | table |
| Key | AD_CLIENT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | unique, not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_CLIENTINFO.AD_CLIENT_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_CLIENTINFO.AD_ORG_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_CLIENTINFO.ISACTIVE](../../../source/tables/adempiere.ad_clientinfo.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_CLIENTINFO.CREATED](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_CLIENTINFO.CREATEDBY](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_CLIENTINFO.UPDATED](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_CLIENTINFO.UPDATEDBY](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."updatedby"` |
| `ISDISCOUNTLINEAMT` | `boolean` |  | not_null | [ADEMPIERE.AD_CLIENTINFO.ISDISCOUNTLINEAMT](../../../source/tables/adempiere.ad_clientinfo.md) | `CASE bronze."isdiscountlineamt" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CALENDAR_ID` | `bigint` |  | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID" | [ADEMPIERE.AD_CLIENTINFO.C_CALENDAR_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."c_calendar_id"` |
| `C_ACCTSCHEMA1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.AD_CLIENTINFO.C_ACCTSCHEMA1_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."c_acctschema1_id"` |
| `C_UOM_VOLUME_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.AD_CLIENTINFO.C_UOM_VOLUME_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."c_uom_volume_id"` |
| `C_UOM_WEIGHT_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.AD_CLIENTINFO.C_UOM_WEIGHT_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."c_uom_weight_id"` |
| `C_UOM_LENGTH_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.AD_CLIENTINFO.C_UOM_LENGTH_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."c_uom_length_id"` |
| `C_UOM_TIME_ID` | `bigint` |  | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.AD_CLIENTINFO.C_UOM_TIME_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."c_uom_time_id"` |
| `AD_TREE_MENU_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.AD_CLIENTINFO.AD_TREE_MENU_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_tree_menu_id"` |
| `AD_TREE_ORG_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.AD_CLIENTINFO.AD_TREE_ORG_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_tree_org_id"` |
| `AD_TREE_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.AD_CLIENTINFO.AD_TREE_BPARTNER_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_tree_bpartner_id"` |
| `AD_TREE_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.AD_CLIENTINFO.AD_TREE_PROJECT_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_tree_project_id"` |
| `AD_TREE_SALESREGION_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.AD_CLIENTINFO.AD_TREE_SALESREGION_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_tree_salesregion_id"` |
| `AD_TREE_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.AD_CLIENTINFO.AD_TREE_PRODUCT_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_tree_product_id"` |
| `M_PRODUCTFREIGHT_ID` | `bigint` | Default Product for Freightcosts | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.AD_CLIENTINFO.M_PRODUCTFREIGHT_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."m_productfreight_id"` |
| `C_BPARTNERCASHTRX_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.AD_CLIENTINFO.C_BPARTNERCASHTRX_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."c_bpartnercashtrx_id"` |
| `KEEPLOGDAYS` | `bigint` |  |  | [ADEMPIERE.AD_CLIENTINFO.KEEPLOGDAYS](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."keeplogdays"` |
| `AD_TREE_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.AD_CLIENTINFO.AD_TREE_ACTIVITY_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_tree_activity_id"` |
| `AD_TREE_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | [ADEMPIERE.AD_CLIENTINFO.AD_TREE_CAMPAIGN_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_tree_campaign_id"` |
| `LOGO_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_CLIENTINFO.LOGO_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."logo_id"` |
| `LOGOREPORT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_CLIENTINFO.LOGOREPORT_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."logoreport_id"` |
| `LOGOWEB_ID` | `bigint` |  | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | [ADEMPIERE.AD_CLIENTINFO.LOGOWEB_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."logoweb_id"` |
| `AD_CLIENTINFO_UU` | `varchar` |  |  | [ADEMPIERE.AD_CLIENTINFO.AD_CLIENTINFO_UU](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_clientinfo_uu"` |
| `AD_STORAGEPROVIDER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID" | [ADEMPIERE.AD_CLIENTINFO.AD_STORAGEPROVIDER_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."ad_storageprovider_id"` |
| `STORAGEARCHIVE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID" | [ADEMPIERE.AD_CLIENTINFO.STORAGEARCHIVE_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."storagearchive_id"` |
| `C_CHARGEFREIGHT_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.AD_CLIENTINFO.C_CHARGEFREIGHT_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."c_chargefreight_id"` |
| `FY_STARTDATE` | `timestamp(6)` |  |  | [ADEMPIERE.AD_CLIENTINFO.FY_STARTDATE](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."fy_startdate"` |
| `ISCONFIRMONDOCCLOSE` | `boolean` |  | not_null | [ADEMPIERE.AD_CLIENTINFO.ISCONFIRMONDOCCLOSE](../../../source/tables/adempiere.ad_clientinfo.md) | `CASE bronze."isconfirmondocclose" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCONFIRMONDOCVOID` | `boolean` |  | not_null | [ADEMPIERE.AD_CLIENTINFO.ISCONFIRMONDOCVOID](../../../source/tables/adempiere.ad_clientinfo.md) | `CASE bronze."isconfirmondocvoid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `STORAGEIMAGE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID" | [ADEMPIERE.AD_CLIENTINFO.STORAGEIMAGE_ID](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."storageimage_id"` |
| `TIMEZONE` | `varchar` |  |  | [ADEMPIERE.AD_CLIENTINFO.TIMEZONE](../../../source/tables/adempiere.ad_clientinfo.md) | `bronze."timezone"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | unique | primary-key | the source's primary key | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADCLIENTINFO | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISDISCOUNTLINEAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_CALENDAR_ID` | relationships → ADEMPIERE__C_CALENDAR."C_CALENDAR_ID" | foreign-key | foreign key CCALENDAR_ADCLIENTINFO | — |
| `C_ACCTSCHEMA1_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA1_ADCLIENTINFO | — |
| `C_UOM_VOLUME_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key C_UOM_VOLUME_AD_CLIENTINFO | — |
| `C_UOM_WEIGHT_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key C_UOM_WEIGHT_AD_CLIENTINFO | — |
| `C_UOM_LENGTH_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key C_UOM_LENGTH_AD_CLIENTINFO | — |
| `C_UOM_TIME_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key C_UOM_TIME_AD_CLIENTINFO | — |
| `AD_TREE_MENU_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEMENU_ADCLIENTINFO | — |
| `AD_TREE_ORG_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEORG_ADCLIENTINFO | — |
| `AD_TREE_BPARTNER_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEBPARTNER_ADCLIENTINFO | — |
| `AD_TREE_PROJECT_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEPROJECT_ADCLIENTINFO | — |
| `AD_TREE_SALESREGION_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREESALESREG_ADCLIENTINFO | — |
| `AD_TREE_PRODUCT_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEPRODUCT_ADCLIENTINFO | — |
| `M_PRODUCTFREIGHT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCTFREIGHT_ADCLIENTINFO | — |
| `C_BPARTNERCASHTRX_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNERCASHTRX_ADCLIENTINFO | — |
| `AD_TREE_ACTIVITY_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREEACTIVITY_ADCLIENTINFO | — |
| `AD_TREE_CAMPAIGN_ID` | relationships → ADEMPIERE__AD_TREE."AD_TREE_ID" | foreign-key | foreign key ADTREECAMPAIGN_ADCLIENTINFO | — |
| `LOGO_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key LOGO_ADCLIENTINFO | — |
| `LOGOREPORT_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key LOGOREPORT_ADCLIENTINFO | — |
| `LOGOWEB_ID` | relationships → ADEMPIERE__AD_IMAGE."AD_IMAGE_ID" | foreign-key | foreign key LOGOWEB_ADCLIENTINFO | — |
| `AD_STORAGEPROVIDER_ID` | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID" | foreign-key | foreign key ADSTORAGEPROVIDER_ADCLIENTINFO | — |
| `STORAGEARCHIVE_ID` | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID" | foreign-key | foreign key STORAGEARCHIVE_ADCLIENTINFO | — |
| `C_CHARGEFREIGHT_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGEFREIGHT_ADCLIENTINFO | — |
| `ISCONFIRMONDOCCLOSE` | not_null | not-null | the source column is NOT NULL | — |
| `ISCONFIRMONDOCVOID` | not_null | not-null | the source column is NOT NULL | — |
| `STORAGEIMAGE_ID` | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID" | foreign-key | foreign key STORAGEIMAGE_ADCLIENTINFO | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_CLIENTINFO') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_CLIENTINFO') }}
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISDISCOUNTLINEAMT" when 'Y' then true when 'N' then false end as "ISDISCOUNTLINEAMT",
    "C_CALENDAR_ID",
    "C_ACCTSCHEMA1_ID",
    "C_UOM_VOLUME_ID",
    "C_UOM_WEIGHT_ID",
    "C_UOM_LENGTH_ID",
    "C_UOM_TIME_ID",
    "AD_TREE_MENU_ID",
    "AD_TREE_ORG_ID",
    "AD_TREE_BPARTNER_ID",
    "AD_TREE_PROJECT_ID",
    "AD_TREE_SALESREGION_ID",
    "AD_TREE_PRODUCT_ID",
    "M_PRODUCTFREIGHT_ID",
    "C_BPARTNERCASHTRX_ID",
    "KEEPLOGDAYS",
    "AD_TREE_ACTIVITY_ID",
    "AD_TREE_CAMPAIGN_ID",
    "LOGO_ID",
    "LOGOREPORT_ID",
    "LOGOWEB_ID",
    "AD_CLIENTINFO_UU",
    "AD_STORAGEPROVIDER_ID",
    "STORAGEARCHIVE_ID",
    "C_CHARGEFREIGHT_ID",
    "FY_STARTDATE",
    case "ISCONFIRMONDOCCLOSE" when 'Y' then true when 'N' then false end as "ISCONFIRMONDOCCLOSE",
    case "ISCONFIRMONDOCVOID" when 'Y' then true when 'N' then false end as "ISCONFIRMONDOCVOID",
    "STORAGEIMAGE_ID",
    "TIMEZONE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
