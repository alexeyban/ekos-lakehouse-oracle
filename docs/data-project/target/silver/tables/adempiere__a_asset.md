---
title: "ADEMPIERE__A_ASSET"
order: 456
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.bdbc29
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_ASSET

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET](../../../source/tables/adempiere.a_asset.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET` |
| Relation | `silver_ADEMPIERE.A_ASSET` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET.sql` |
| Materialized | table |
| Key | A_ASSET_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_ASSET_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_ASSET.A_ASSET_ID](../../../source/tables/adempiere.a_asset.md) | `latest."a_asset_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET.AD_CLIENT_ID](../../../source/tables/adempiere.a_asset.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET.AD_ORG_ID](../../../source/tables/adempiere.a_asset.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET.ISACTIVE](../../../source/tables/adempiere.a_asset.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET.CREATED](../../../source/tables/adempiere.a_asset.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET.CREATEDBY](../../../source/tables/adempiere.a_asset.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET.UPDATED](../../../source/tables/adempiere.a_asset.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET.UPDATEDBY](../../../source/tables/adempiere.a_asset.md) | `latest."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.A_ASSET.VALUE](../../../source/tables/adempiere.a_asset.md) | `latest."value"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.A_ASSET.NAME](../../../source/tables/adempiere.a_asset.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.A_ASSET.DESCRIPTION](../../../source/tables/adempiere.a_asset.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.A_ASSET.HELP](../../../source/tables/adempiere.a_asset.md) | `latest."help"` |
| `A_ASSET_GROUP_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | [ADEMPIERE.A_ASSET.A_ASSET_GROUP_ID](../../../source/tables/adempiere.a_asset.md) | `latest."a_asset_group_id"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.A_ASSET.M_PRODUCT_ID](../../../source/tables/adempiere.a_asset.md) | `latest."m_product_id"` |
| `SERNO` | `varchar` |  |  | [ADEMPIERE.A_ASSET.SERNO](../../../source/tables/adempiere.a_asset.md) | `latest."serno"` |
| `LOT` | `varchar` |  |  | [ADEMPIERE.A_ASSET.LOT](../../../source/tables/adempiere.a_asset.md) | `latest."lot"` |
| `VERSIONNO` | `varchar` |  |  | [ADEMPIERE.A_ASSET.VERSIONNO](../../../source/tables/adempiere.a_asset.md) | `latest."versionno"` |
| `GUARANTEEDATE` | `timestamp(6)` | Guarantee Valid Unyil |  | [ADEMPIERE.A_ASSET.GUARANTEEDATE](../../../source/tables/adempiere.a_asset.md) | `latest."guaranteedate"` |
| `ASSETSERVICEDATE` | `timestamp(6)` | Date Last Serviced |  | [ADEMPIERE.A_ASSET.ASSETSERVICEDATE](../../../source/tables/adempiere.a_asset.md) | `latest."assetservicedate"` |
| `ISOWNED` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET.ISOWNED](../../../source/tables/adempiere.a_asset.md) | `CASE latest."isowned" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ASSETDEPRECIATIONDATE` | `timestamp(6)` | Date Last Depreciated |  | [ADEMPIERE.A_ASSET.ASSETDEPRECIATIONDATE](../../../source/tables/adempiere.a_asset.md) | `latest."assetdepreciationdate"` |
| `USELIFEYEARS` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET.USELIFEYEARS](../../../source/tables/adempiere.a_asset.md) | `latest."uselifeyears"` |
| `USELIFEMONTHS` | `bigint` |  |  | [ADEMPIERE.A_ASSET.USELIFEMONTHS](../../../source/tables/adempiere.a_asset.md) | `latest."uselifemonths"` |
| `LIFEUSEUNITS` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET.LIFEUSEUNITS](../../../source/tables/adempiere.a_asset.md) | `latest."lifeuseunits"` |
| `USEUNITS` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET.USEUNITS](../../../source/tables/adempiere.a_asset.md) | `latest."useunits"` |
| `ISDISPOSED` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET.ISDISPOSED](../../../source/tables/adempiere.a_asset.md) | `CASE latest."isdisposed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ASSETDISPOSALDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET.ASSETDISPOSALDATE](../../../source/tables/adempiere.a_asset.md) | `latest."assetdisposaldate"` |
| `ISINPOSESSION` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET.ISINPOSESSION](../../../source/tables/adempiere.a_asset.md) | `CASE latest."isinposession" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LOCATIONCOMMENT` | `varchar` |  |  | [ADEMPIERE.A_ASSET.LOCATIONCOMMENT](../../../source/tables/adempiere.a_asset.md) | `latest."locationcomment"` |
| `M_LOCATOR_ID` | `bigint` |  | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.A_ASSET.M_LOCATOR_ID](../../../source/tables/adempiere.a_asset.md) | `latest."m_locator_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.A_ASSET.C_BPARTNER_ID](../../../source/tables/adempiere.a_asset.md) | `latest."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.A_ASSET.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.a_asset.md) | `latest."c_bpartner_location_id"` |
| `C_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.A_ASSET.C_LOCATION_ID](../../../source/tables/adempiere.a_asset.md) | `latest."c_location_id"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.A_ASSET.PROCESSING](../../../source/tables/adempiere.a_asset.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEPRECIATED` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET.ISDEPRECIATED](../../../source/tables/adempiere.a_asset.md) | `CASE latest."isdepreciated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFULLYDEPRECIATED` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET.ISFULLYDEPRECIATED](../../../source/tables/adempiere.a_asset.md) | `CASE latest."isfullydepreciated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.A_ASSET.AD_USER_ID](../../../source/tables/adempiere.a_asset.md) | `latest."ad_user_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.A_ASSET.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.a_asset.md) | `latest."m_attributesetinstance_id"` |
| `QTY` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET.QTY](../../../source/tables/adempiere.a_asset.md) | `latest."qty"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.A_ASSET.C_PROJECT_ID](../../../source/tables/adempiere.a_asset.md) | `latest."c_project_id"` |
| `C_BPARTNERSR_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.A_ASSET.C_BPARTNERSR_ID](../../../source/tables/adempiere.a_asset.md) | `latest."c_bpartnersr_id"` |
| `M_INOUTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.A_ASSET.M_INOUTLINE_ID](../../../source/tables/adempiere.a_asset.md) | `latest."m_inoutline_id"` |
| `LASTMAINTENENCEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET.LASTMAINTENENCEDATE](../../../source/tables/adempiere.a_asset.md) | `latest."lastmaintenencedate"` |
| `NEXTMAINTENENCEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET.NEXTMAINTENENCEDATE](../../../source/tables/adempiere.a_asset.md) | `latest."nextmaintenencedate"` |
| `LASTMAINTENANCEUSEUNIT` | `bigint` |  |  | [ADEMPIERE.A_ASSET.LASTMAINTENANCEUSEUNIT](../../../source/tables/adempiere.a_asset.md) | `latest."lastmaintenanceuseunit"` |
| `NEXTMAINTENANCEUSEUNIT` | `bigint` |  |  | [ADEMPIERE.A_ASSET.NEXTMAINTENANCEUSEUNIT](../../../source/tables/adempiere.a_asset.md) | `latest."nextmaintenanceuseunit"` |
| `LEASETERMINATIONDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET.LEASETERMINATIONDATE](../../../source/tables/adempiere.a_asset.md) | `latest."leaseterminationdate"` |
| `LEASE_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.A_ASSET.LEASE_BPARTNER_ID](../../../source/tables/adempiere.a_asset.md) | `latest."lease_bpartner_id"` |
| `LASTMAINTENANCENOTE` | `varchar` |  |  | [ADEMPIERE.A_ASSET.LASTMAINTENANCENOTE](../../../source/tables/adempiere.a_asset.md) | `latest."lastmaintenancenote"` |
| `LASTMAINTENANCEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET.LASTMAINTENANCEDATE](../../../source/tables/adempiere.a_asset.md) | `latest."lastmaintenancedate"` |
| `LASTMAINTENANCEUNIT` | `bigint` |  |  | [ADEMPIERE.A_ASSET.LASTMAINTENANCEUNIT](../../../source/tables/adempiere.a_asset.md) | `latest."lastmaintenanceunit"` |
| `NEXTMAINTENENCEUNIT` | `bigint` |  |  | [ADEMPIERE.A_ASSET.NEXTMAINTENENCEUNIT](../../../source/tables/adempiere.a_asset.md) | `latest."nextmaintenenceunit"` |
| `A_ASSET_CREATEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET.A_ASSET_CREATEDATE](../../../source/tables/adempiere.a_asset.md) | `latest."a_asset_createdate"` |
| `A_ASSET_REVALDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET.A_ASSET_REVALDATE](../../../source/tables/adempiere.a_asset.md) | `latest."a_asset_revaldate"` |
| `A_PARENT_ASSET_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET.A_PARENT_ASSET_ID](../../../source/tables/adempiere.a_asset.md) | `latest."a_parent_asset_id"` |
| `A_QTY_CURRENT` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET.A_QTY_CURRENT](../../../source/tables/adempiere.a_asset.md) | `latest."a_qty_current"` |
| `A_QTY_ORIGINAL` | `decimal(38,10)` |  |  | [ADEMPIERE.A_ASSET.A_QTY_ORIGINAL](../../../source/tables/adempiere.a_asset.md) | `latest."a_qty_original"` |
| `A_ASSET_UU` | `varchar` |  |  | [ADEMPIERE.A_ASSET.A_ASSET_UU](../../../source/tables/adempiere.a_asset.md) | `latest."a_asset_uu"` |
| `A_ASSET_CLASS_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET_CLASS."A_ASSET_CLASS_ID" | [ADEMPIERE.A_ASSET.A_ASSET_CLASS_ID](../../../source/tables/adempiere.a_asset.md) | `latest."a_asset_class_id"` |
| `A_ASSET_STATUS` | `varchar` |  | not_null, accepted_values ['AC', 'DI', 'DP', 'NW', 'PR', 'RE', 'SO'] | [ADEMPIERE.A_ASSET.A_ASSET_STATUS](../../../source/tables/adempiere.a_asset.md) | `latest."a_asset_status"` |
| `A_ASSET_ACTION` | `varchar` |  | not_null, accepted_values ['DI', 'IB', 'MD', 'OB', 'RE', 'RT', 'TR'] | [ADEMPIERE.A_ASSET.A_ASSET_ACTION](../../../source/tables/adempiere.a_asset.md) | `latest."a_asset_action"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET.PROCESSED](../../../source/tables/adempiere.a_asset.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ASSETACTIVATIONDATE` | `timestamp(6)` |  |  | [ADEMPIERE.A_ASSET.ASSETACTIVATIONDATE](../../../source/tables/adempiere.a_asset.md) | `latest."assetactivationdate"` |
| `INVENTORYNO` | `varchar` |  |  | [ADEMPIERE.A_ASSET.INVENTORYNO](../../../source/tables/adempiere.a_asset.md) | `latest."inventoryno"` |
| `A_ASSET_TYPE_ID` | `bigint` |  | relationships → ADEMPIERE__A_ASSET_TYPE."A_ASSET_TYPE_ID" | [ADEMPIERE.A_ASSET.A_ASSET_TYPE_ID](../../../source/tables/adempiere.a_asset.md) | `latest."a_asset_type_id"` |
| `A_ASSETTYPE` | `varchar` |  | not_null | [ADEMPIERE.A_ASSET.A_ASSETTYPE](../../../source/tables/adempiere.a_asset.md) | `latest."a_assettype"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.A_ASSET.C_ACTIVITY_ID](../../../source/tables/adempiere.a_asset.md) | `latest."c_activity_id"` |
| `MANUFACTURER` | `varchar` |  |  | [ADEMPIERE.A_ASSET.MANUFACTURER](../../../source/tables/adempiere.a_asset.md) | `latest."manufacturer"` |
| `MANUFACTUREDYEAR` | `bigint` |  |  | [ADEMPIERE.A_ASSET.MANUFACTUREDYEAR](../../../source/tables/adempiere.a_asset.md) | `latest."manufacturedyear"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_ASSET_ID` | unique | primary-key | the source's primary key | — |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_GROUP_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_GROUP_ID` | relationships → ADEMPIERE__A_ASSET_GROUP."A_ASSET_GROUP_ID" | foreign-key | foreign key AASSETGROUP_AASSET | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_AASSET | — |
| `ISOWNED` | not_null | not-null | the source column is NOT NULL | — |
| `ISDISPOSED` | not_null | not-null | the source column is NOT NULL | — |
| `ISINPOSESSION` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_AASSET | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_AASSET | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPLOCATION_AASSET | — |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCATION_AASSET | — |
| `ISDEPRECIATED` | not_null | not-null | the source column is NOT NULL | — |
| `ISFULLYDEPRECIATED` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_AASSET | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_AASSET | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_AASSET | — |
| `C_BPARTNERSR_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNERSR_AASSET | — |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_AASSET | — |
| `LEASE_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key LEASEBPARTNER_AASSET | — |
| `A_PARENT_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key APARENTASSET_AASSET | — |
| `A_ASSET_CLASS_ID` | relationships → ADEMPIERE__A_ASSET_CLASS."A_ASSET_CLASS_ID" | foreign-key | foreign key AASSETCLASS_AASSET | — |
| `A_ASSET_STATUS` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_STATUS` | accepted_values ['AC', 'DI', 'DP', 'NW', 'PR', 'RE', 'SO'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `A_ASSET_ACTION` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ACTION` | accepted_values ['DI', 'IB', 'MD', 'OB', 'RE', 'RT', 'TR'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_TYPE_ID` | relationships → ADEMPIERE__A_ASSET_TYPE."A_ASSET_TYPE_ID" | foreign-key | foreign key AASSETTYPE_AASSET | — |
| `A_ASSETTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_AASSET | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "A_ASSET_GROUP_ID",
    "M_PRODUCT_ID",
    "SERNO",
    "LOT",
    "VERSIONNO",
    "GUARANTEEDATE",
    "ASSETSERVICEDATE",
    case "ISOWNED" when 'Y' then true when 'N' then false end as "ISOWNED",
    "ASSETDEPRECIATIONDATE",
    "USELIFEYEARS",
    "USELIFEMONTHS",
    "LIFEUSEUNITS",
    "USEUNITS",
    case "ISDISPOSED" when 'Y' then true when 'N' then false end as "ISDISPOSED",
    "ASSETDISPOSALDATE",
    case "ISINPOSESSION" when 'Y' then true when 'N' then false end as "ISINPOSESSION",
    "LOCATIONCOMMENT",
    "M_LOCATOR_ID",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "C_LOCATION_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "ISDEPRECIATED" when 'Y' then true when 'N' then false end as "ISDEPRECIATED",
    case "ISFULLYDEPRECIATED" when 'Y' then true when 'N' then false end as "ISFULLYDEPRECIATED",
    "AD_USER_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "QTY",
    "C_PROJECT_ID",
    "C_BPARTNERSR_ID",
    "M_INOUTLINE_ID",
    "LASTMAINTENENCEDATE",
    "NEXTMAINTENENCEDATE",
    "LASTMAINTENANCEUSEUNIT",
    "NEXTMAINTENANCEUSEUNIT",
    "LEASETERMINATIONDATE",
    "LEASE_BPARTNER_ID",
    "LASTMAINTENANCENOTE",
    "LASTMAINTENANCEDATE",
    "LASTMAINTENANCEUNIT",
    "NEXTMAINTENENCEUNIT",
    "A_ASSET_CREATEDATE",
    "A_ASSET_REVALDATE",
    "A_PARENT_ASSET_ID",
    "A_QTY_CURRENT",
    "A_QTY_ORIGINAL",
    "A_ASSET_UU",
    "A_ASSET_CLASS_ID",
    "A_ASSET_STATUS",
    "A_ASSET_ACTION",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "ASSETACTIVATIONDATE",
    "INVENTORYNO",
    "A_ASSET_TYPE_ID",
    "A_ASSETTYPE",
    "C_ACTIVITY_ID",
    "MANUFACTURER",
    "MANUFACTUREDYEAR",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
