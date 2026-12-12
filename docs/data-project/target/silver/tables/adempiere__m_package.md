---
title: "ADEMPIERE__M_PACKAGE"
order: 864
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4ae3f2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_PACKAGE

The silver table `silver_ADEMPIERE.M_PACKAGE` holds the source table `ADEMPIERE.M_PACKAGE` cleaned and typed for use: 72 column(s) checked by 45 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PACKAGE](../../../source/data-model/m/m_package.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PACKAGE` |
| Relation | `silver_ADEMPIERE.M_PACKAGE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PACKAGE.sql` |
| Materialized | table |
| Key | M_PACKAGE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_PACKAGE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_PACKAGE.M_PACKAGE_ID](../../../source/data-model/m/m_package.md) | `latest."m_package_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_PACKAGE.AD_CLIENT_ID](../../../source/data-model/m/m_package.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_PACKAGE.AD_ORG_ID](../../../source/data-model/m/m_package.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISACTIVE](../../../source/data-model/m/m_package.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PACKAGE.CREATED](../../../source/data-model/m/m_package.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PACKAGE.CREATEDBY](../../../source/data-model/m/m_package.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PACKAGE.UPDATED](../../../source/data-model/m/m_package.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PACKAGE.UPDATEDBY](../../../source/data-model/m/m_package.md) | `latest."updatedby"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.M_PACKAGE.DOCUMENTNO](../../../source/data-model/m/m_package.md) | `latest."documentno"` |
| `M_INOUT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.M_PACKAGE.M_INOUT_ID](../../../source/data-model/m/m_package.md) | `latest."m_inout_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_PACKAGE.DESCRIPTION](../../../source/data-model/m/m_package.md) | `latest."description"` |
| `M_SHIPPER_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.M_PACKAGE.M_SHIPPER_ID](../../../source/data-model/m/m_package.md) | `latest."m_shipper_id"` |
| `TRACKINGINFO` | `varchar` |  | [ADEMPIERE.M_PACKAGE.TRACKINGINFO](../../../source/data-model/m/m_package.md) | `latest."trackinginfo"` |
| `DATERECEIVED` | `timestamp(6)` |  | [ADEMPIERE.M_PACKAGE.DATERECEIVED](../../../source/data-model/m/m_package.md) | `latest."datereceived"` |
| `RECEIVEDINFO` | `varchar` |  | [ADEMPIERE.M_PACKAGE.RECEIVEDINFO](../../../source/data-model/m/m_package.md) | `latest."receivedinfo"` |
| `SHIPDATE` | `timestamp(6)` |  | [ADEMPIERE.M_PACKAGE.SHIPDATE](../../../source/data-model/m/m_package.md) | `latest."shipdate"` |
| `M_PACKAGE_UU` | `varchar` |  | [ADEMPIERE.M_PACKAGE.M_PACKAGE_UU](../../../source/data-model/m/m_package.md) | `latest."m_package_uu"` |
| `BOXCOUNT` | `bigint` |  | [ADEMPIERE.M_PACKAGE.BOXCOUNT](../../../source/data-model/m/m_package.md) | `latest."boxcount"` |
| `CASHONDELIVERY` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.CASHONDELIVERY](../../../source/data-model/m/m_package.md) | `CASE latest."cashondelivery" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_BPARTNER_LOCATION_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_PACKAGE.C_BPARTNER_LOCATION_ID](../../../source/data-model/m/m_package.md) | `latest."c_bpartner_location_id"` |
| `C_CURRENCY_ID` | `bigint` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.M_PACKAGE.C_CURRENCY_ID](../../../source/data-model/m/m_package.md) | `latest."c_currency_id"` |
| `C_UOM_LENGTH_ID` | `bigint` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_PACKAGE.C_UOM_LENGTH_ID](../../../source/data-model/m/m_package.md) | `latest."c_uom_length_id"` |
| `C_UOM_WEIGHT_ID` | `bigint` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_PACKAGE.C_UOM_WEIGHT_ID](../../../source/data-model/m/m_package.md) | `latest."c_uom_weight_id"` |
| `DELIVERYCONFIRMATION` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.DELIVERYCONFIRMATION](../../../source/data-model/m/m_package.md) | `CASE latest."deliveryconfirmation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOTHAZARDCLASSORDIVISION` | `varchar` | accepted values `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, `2.2` 2.2 - Nonflammable Gas, `3` Class 3 - Flammable Liquids, `4` Class 4, `4.1` 4.1 - Flammable Solids, `4.2` 4.2 - Spontaneous Combustibles, `4.3` 4.3 - Dangerous When Wet, `5` Class 5 - Oxidizing Substances and Organic Peroxides, `5.1` 5.1 - Oxidizers, `5.2` 5.2 - Organic Peroxides, `6` Class 6 - Toxic (Poisonous) and Infectious Substances, `6.1` 6.1 - Toxic Substances, `6.2` 6.2 - Infectious Substances, `7` Class 7 - Radioactive Material, `8` Class 8 - Corrosives, `9` Class 9 - Miscellaneous Dangerous Goods | [ADEMPIERE.M_PACKAGE.DOTHAZARDCLASSORDIVISION](../../../source/data-model/m/m_package.md) | `latest."dothazardclassordivision"` |
| `HANDLINGCHARGE` | `decimal(38,10)` |  | [ADEMPIERE.M_PACKAGE.HANDLINGCHARGE](../../../source/data-model/m/m_package.md) | `latest."handlingcharge"` |
| `HEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.M_PACKAGE.HEIGHT](../../../source/data-model/m/m_package.md) | `latest."height"` |
| `HOMEDELIVERYPREMIUMDATE` | `timestamp(6)` |  | [ADEMPIERE.M_PACKAGE.HOMEDELIVERYPREMIUMDATE](../../../source/data-model/m/m_package.md) | `latest."homedeliverypremiumdate"` |
| `HOMEDELIVERYPREMIUMTYPE` | `varchar` | accepted values `APPOINTMENT` Appointment, `DATE_CERTAIN` Date Certain, `EVENING` Evening | [ADEMPIERE.M_PACKAGE.HOMEDELIVERYPREMIUMTYPE](../../../source/data-model/m/m_package.md) | `latest."homedeliverypremiumtype"` |
| `INSUREDAMOUNT` | `decimal(38,10)` |  | [ADEMPIERE.M_PACKAGE.INSUREDAMOUNT](../../../source/data-model/m/m_package.md) | `latest."insuredamount"` |
| `ISACCESSIBLE` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISACCESSIBLE](../../../source/data-model/m/m_package.md) | `CASE latest."isaccessible" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCARGOAIRCRAFTONLY` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISCARGOAIRCRAFTONLY](../../../source/data-model/m/m_package.md) | `CASE latest."iscargoaircraftonly" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDRYICE` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISDRYICE](../../../source/data-model/m/m_package.md) | `CASE latest."isdryice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDUTIABLE` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISDUTIABLE](../../../source/data-model/m/m_package.md) | `CASE latest."isdutiable" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFUTUREDAYSHIPMENT` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISFUTUREDAYSHIPMENT](../../../source/data-model/m/m_package.md) | `CASE latest."isfuturedayshipment" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISHAZMAT` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISHAZMAT](../../../source/data-model/m/m_package.md) | `CASE latest."ishazmat" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISHOLDATLOCATION` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISHOLDATLOCATION](../../../source/data-model/m/m_package.md) | `CASE latest."isholdatlocation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISIGNOREZIPNOTFOUND` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISIGNOREZIPNOTFOUND](../../../source/data-model/m/m_package.md) | `CASE latest."isignorezipnotfound" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISIGNOREZIPSTATENOTMATCH` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISIGNOREZIPSTATENOTMATCH](../../../source/data-model/m/m_package.md) | `CASE latest."isignorezipstatenotmatch" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISRESIDENTIAL` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISRESIDENTIAL](../../../source/data-model/m/m_package.md) | `CASE latest."isresidential" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LABELPRINT` | `varchar` |  | [ADEMPIERE.M_PACKAGE.LABELPRINT](../../../source/data-model/m/m_package.md) | `latest."labelprint"` |
| `LATESTPICKUPTIME` | `timestamp(6)` |  | [ADEMPIERE.M_PACKAGE.LATESTPICKUPTIME](../../../source/data-model/m/m_package.md) | `latest."latestpickuptime"` |
| `LENGTH` | `decimal(38,10)` |  | [ADEMPIERE.M_PACKAGE.LENGTH](../../../source/data-model/m/m_package.md) | `latest."length"` |
| `NOTIFICATIONTYPE` | `varchar` | accepted values `RE` Recipient, `RS` Recipient / Sender, `SE` Sender | [ADEMPIERE.M_PACKAGE.NOTIFICATIONTYPE](../../../source/data-model/m/m_package.md) | `latest."notificationtype"` |
| `OPROCESSING` | `varchar` |  | [ADEMPIERE.M_PACKAGE.OPROCESSING](../../../source/data-model/m/m_package.md) | `latest."oprocessing"` |
| `PRICE` | `decimal(38,10)` |  | [ADEMPIERE.M_PACKAGE.PRICE](../../../source/data-model/m/m_package.md) | `latest."price"` |
| `PRICEACTUAL` | `decimal(38,10)` |  | [ADEMPIERE.M_PACKAGE.PRICEACTUAL](../../../source/data-model/m/m_package.md) | `latest."priceactual"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.PROCESSED](../../../source/data-model/m/m_package.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RATEINQUIRYMESSAGE` | `varchar` |  | [ADEMPIERE.M_PACKAGE.RATEINQUIRYMESSAGE](../../../source/data-model/m/m_package.md) | `latest."rateinquirymessage"` |
| `ISSATURDAYDELIVERY` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISSATURDAYDELIVERY](../../../source/data-model/m/m_package.md) | `CASE latest."issaturdaydelivery" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSATURDAYPICKUP` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISSATURDAYPICKUP](../../../source/data-model/m/m_package.md) | `CASE latest."issaturdaypickup" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SHIPPINGRATEINQUIRY` | `varchar` |  | [ADEMPIERE.M_PACKAGE.SHIPPINGRATEINQUIRY](../../../source/data-model/m/m_package.md) | `latest."shippingrateinquiry"` |
| `SHIPPINGRESPMESSAGE` | `varchar` |  | [ADEMPIERE.M_PACKAGE.SHIPPINGRESPMESSAGE](../../../source/data-model/m/m_package.md) | `latest."shippingrespmessage"` |
| `SURCHARGES` | `decimal(38,10)` |  | [ADEMPIERE.M_PACKAGE.SURCHARGES](../../../source/data-model/m/m_package.md) | `latest."surcharges"` |
| `TRACKINGNO` | `varchar` |  | [ADEMPIERE.M_PACKAGE.TRACKINGNO](../../../source/data-model/m/m_package.md) | `latest."trackingno"` |
| `VOIDIT` | `varchar` |  | [ADEMPIERE.M_PACKAGE.VOIDIT](../../../source/data-model/m/m_package.md) | `latest."voidit"` |
| `WEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.M_PACKAGE.WEIGHT](../../../source/data-model/m/m_package.md) | `latest."weight"` |
| `WIDTH` | `decimal(38,10)` |  | [ADEMPIERE.M_PACKAGE.WIDTH](../../../source/data-model/m/m_package.md) | `latest."width"` |
| `C_BP_SHIPPINGACCT_ID` | `bigint` | relationships → ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID" | [ADEMPIERE.M_PACKAGE.C_BP_SHIPPINGACCT_ID](../../../source/data-model/m/m_package.md) | `latest."c_bp_shippingacct_id"` |
| `DUTIESSHIPPERACCOUNT` | `varchar` |  | [ADEMPIERE.M_PACKAGE.DUTIESSHIPPERACCOUNT](../../../source/data-model/m/m_package.md) | `latest."dutiesshipperaccount"` |
| `M_SHIPPERLABELS_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID" | [ADEMPIERE.M_PACKAGE.M_SHIPPERLABELS_ID](../../../source/data-model/m/m_package.md) | `latest."m_shipperlabels_id"` |
| `M_SHIPPERPACKAGING_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID" | [ADEMPIERE.M_PACKAGE.M_SHIPPERPACKAGING_ID](../../../source/data-model/m/m_package.md) | `latest."m_shipperpackaging_id"` |
| `M_SHIPPERPICKUPTYPES_ID` | `bigint` | relationships → ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID" | [ADEMPIERE.M_PACKAGE.M_SHIPPERPICKUPTYPES_ID](../../../source/data-model/m/m_package.md) | `latest."m_shipperpickuptypes_id"` |
| `SHIPPERACCOUNT` | `varchar` |  | [ADEMPIERE.M_PACKAGE.SHIPPERACCOUNT](../../../source/data-model/m/m_package.md) | `latest."shipperaccount"` |
| `HOMEDELIVERYPREMIUMPHONE` | `varchar` |  | [ADEMPIERE.M_PACKAGE.HOMEDELIVERYPREMIUMPHONE](../../../source/data-model/m/m_package.md) | `latest."homedeliverypremiumphone"` |
| `DRYICEWEIGHT` | `decimal(38,10)` |  | [ADEMPIERE.M_PACKAGE.DRYICEWEIGHT](../../../source/data-model/m/m_package.md) | `latest."dryiceweight"` |
| `NOTIFICATIONMESSAGE` | `varchar` |  | [ADEMPIERE.M_PACKAGE.NOTIFICATIONMESSAGE](../../../source/data-model/m/m_package.md) | `latest."notificationmessage"` |
| `ISVERBALCONFIRMATION` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISVERBALCONFIRMATION](../../../source/data-model/m/m_package.md) | `CASE latest."isverbalconfirmation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISADDEDHANDLING` | `boolean` | not_null | [ADEMPIERE.M_PACKAGE.ISADDEDHANDLING](../../../source/data-model/m/m_package.md) | `CASE latest."isaddedhandling" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PAYMENTRULE` | `varchar` | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | [ADEMPIERE.M_PACKAGE.PAYMENTRULE](../../../source/data-model/m/m_package.md) | `latest."paymentrule"` |
| `DELIVERYCONFIRMATIONTYPE` | `varchar` | accepted values `ADULT` Adult, `DIRECT` Direct, `INDIRECT` Indirect, `SERVICE_DEFAULT` Service Default | [ADEMPIERE.M_PACKAGE.DELIVERYCONFIRMATIONTYPE](../../../source/data-model/m/m_package.md) | `latest."deliveryconfirmationtype"` |
| `HOLDADDRESS_ID` | `bigint` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.M_PACKAGE.HOLDADDRESS_ID](../../../source/data-model/m/m_package.md) | `latest."holdaddress_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_PACKAGE_ID` | unique | primary-key | the source's primary key |
| `M_PACKAGE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `M_INOUT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_MPACKAGE |
| `M_SHIPPER_ID` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_MPACKAGE |
| `CASHONDELIVERY` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOCATION_MPACKAGE |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_MPACKAGE |
| `C_UOM_LENGTH_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOMLENGTH_MPACKAGE |
| `C_UOM_WEIGHT_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOMWEIGHT_MPACKAGE |
| `DELIVERYCONFIRMATION` | not_null | not-null | the source column is NOT NULL |
| `DOTHAZARDCLASSORDIVISION` | accepted values `1` Class 1 - Explosives, `2` Class 2 - Gases, `2.1` 2.1 - Flammable Gas, `2.2` 2.2 - Nonflammable Gas, `3` Class 3 - Flammable Liquids, `4` Class 4, `4.1` 4.1 - Flammable Solids, `4.2` 4.2 - Spontaneous Combustibles, `4.3` 4.3 - Dangerous When Wet, `5` Class 5 - Oxidizing Substances and Organic Peroxides, `5.1` 5.1 - Oxidizers, `5.2` 5.2 - Organic Peroxides, `6` Class 6 - Toxic (Poisonous) and Infectious Substances, `6.1` 6.1 - Toxic Substances, `6.2` 6.2 - Infectious Substances, `7` Class 7 - Radioactive Material, `8` Class 8 - Corrosives, `9` Class 9 - Miscellaneous Dangerous Goods | code-list | the application model's list (code-declared; the dictionary can add values) |
| `HOMEDELIVERYPREMIUMTYPE` | accepted values `APPOINTMENT` Appointment, `DATE_CERTAIN` Date Certain, `EVENING` Evening | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACCESSIBLE` | not_null | not-null | the source column is NOT NULL |
| `ISCARGOAIRCRAFTONLY` | not_null | not-null | the source column is NOT NULL |
| `ISDRYICE` | not_null | not-null | the source column is NOT NULL |
| `ISDUTIABLE` | not_null | not-null | the source column is NOT NULL |
| `ISFUTUREDAYSHIPMENT` | not_null | not-null | the source column is NOT NULL |
| `ISHAZMAT` | not_null | not-null | the source column is NOT NULL |
| `ISHOLDATLOCATION` | not_null | not-null | the source column is NOT NULL |
| `ISIGNOREZIPNOTFOUND` | not_null | not-null | the source column is NOT NULL |
| `ISIGNOREZIPSTATENOTMATCH` | not_null | not-null | the source column is NOT NULL |
| `ISRESIDENTIAL` | not_null | not-null | the source column is NOT NULL |
| `NOTIFICATIONTYPE` | accepted values `RE` Recipient, `RS` Recipient / Sender, `SE` Sender | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `ISSATURDAYDELIVERY` | not_null | not-null | the source column is NOT NULL |
| `ISSATURDAYPICKUP` | not_null | not-null | the source column is NOT NULL |
| `C_BP_SHIPPINGACCT_ID` | relationships → ADEMPIERE__C_BP_SHIPPINGACCT."C_BP_SHIPPINGACCT_ID" | foreign-key | foreign key CBPSHIPPINGACCT_MPACKAGE |
| `M_SHIPPERLABELS_ID` | relationships → ADEMPIERE__M_SHIPPERLABELS."M_SHIPPERLABELS_ID" | foreign-key | foreign key MSHIPPERLABELS_MPACKAGE |
| `M_SHIPPERPACKAGING_ID` | relationships → ADEMPIERE__M_SHIPPERPACKAGING."M_SHIPPERPACKAGING_ID" | foreign-key | foreign key MSHIPPERPACKAGING_MPACKAGE |
| `M_SHIPPERPICKUPTYPES_ID` | relationships → ADEMPIERE__M_SHIPPERPICKUPTYPES."M_SHIPPERPICKUPTYPES_ID" | foreign-key | foreign key MSHIPPERPICKUPTYPES_MPACKAGE |
| `ISVERBALCONFIRMATION` | not_null | not-null | the source column is NOT NULL |
| `ISADDEDHANDLING` | not_null | not-null | the source column is NOT NULL |
| `PAYMENTRULE` | accepted values `B` Cash, `D` Direct Debit, `K` Credit Card, `M` Mixed POS Payment, `P` On Credit, `S` Check, `T` Direct Deposit | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DELIVERYCONFIRMATIONTYPE` | accepted values `ADULT` Adult, `DIRECT` Direct, `INDIRECT` Indirect, `SERVICE_DEFAULT` Service Default | code-list | the application model's list (code-declared; the dictionary can add values) |
| `HOLDADDRESS_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key HOLDADDRESS_MPACKAGE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PACKAGE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PACKAGE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PACKAGE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_PACKAGE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "M_INOUT_ID",
    "DESCRIPTION",
    "M_SHIPPER_ID",
    "TRACKINGINFO",
    "DATERECEIVED",
    "RECEIVEDINFO",
    "SHIPDATE",
    "M_PACKAGE_UU",
    "BOXCOUNT",
    case "CASHONDELIVERY" when 'Y' then true when 'N' then false end as "CASHONDELIVERY",
    "C_BPARTNER_LOCATION_ID",
    "C_CURRENCY_ID",
    "C_UOM_LENGTH_ID",
    "C_UOM_WEIGHT_ID",
    case "DELIVERYCONFIRMATION" when 'Y' then true when 'N' then false end as "DELIVERYCONFIRMATION",
    "DOTHAZARDCLASSORDIVISION",
    "HANDLINGCHARGE",
    "HEIGHT",
    "HOMEDELIVERYPREMIUMDATE",
    "HOMEDELIVERYPREMIUMTYPE",
    "INSUREDAMOUNT",
    case "ISACCESSIBLE" when 'Y' then true when 'N' then false end as "ISACCESSIBLE",
    case "ISCARGOAIRCRAFTONLY" when 'Y' then true when 'N' then false end as "ISCARGOAIRCRAFTONLY",
    case "ISDRYICE" when 'Y' then true when 'N' then false end as "ISDRYICE",
    case "ISDUTIABLE" when 'Y' then true when 'N' then false end as "ISDUTIABLE",
    case "ISFUTUREDAYSHIPMENT" when 'Y' then true when 'N' then false end as "ISFUTUREDAYSHIPMENT",
    case "ISHAZMAT" when 'Y' then true when 'N' then false end as "ISHAZMAT",
    case "ISHOLDATLOCATION" when 'Y' then true when 'N' then false end as "ISHOLDATLOCATION",
    case "ISIGNOREZIPNOTFOUND" when 'Y' then true when 'N' then false end as "ISIGNOREZIPNOTFOUND",
    case "ISIGNOREZIPSTATENOTMATCH" when 'Y' then true when 'N' then false end as "ISIGNOREZIPSTATENOTMATCH",
    case "ISRESIDENTIAL" when 'Y' then true when 'N' then false end as "ISRESIDENTIAL",
    "LABELPRINT",
    "LATESTPICKUPTIME",
    "LENGTH",
    "NOTIFICATIONTYPE",
    "OPROCESSING",
    "PRICE",
    "PRICEACTUAL",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "RATEINQUIRYMESSAGE",
    case "ISSATURDAYDELIVERY" when 'Y' then true when 'N' then false end as "ISSATURDAYDELIVERY",
    case "ISSATURDAYPICKUP" when 'Y' then true when 'N' then false end as "ISSATURDAYPICKUP",
    "SHIPPINGRATEINQUIRY",
    "SHIPPINGRESPMESSAGE",
    "SURCHARGES",
    "TRACKINGNO",
    "VOIDIT",
    "WEIGHT",
    "WIDTH",
    "C_BP_SHIPPINGACCT_ID",
    "DUTIESSHIPPERACCOUNT",
    "M_SHIPPERLABELS_ID",
    "M_SHIPPERPACKAGING_ID",
    "M_SHIPPERPICKUPTYPES_ID",
    "SHIPPERACCOUNT",
    "HOMEDELIVERYPREMIUMPHONE",
    "DRYICEWEIGHT",
    "NOTIFICATIONMESSAGE",
    case "ISVERBALCONFIRMATION" when 'Y' then true when 'N' then false end as "ISVERBALCONFIRMATION",
    case "ISADDEDHANDLING" when 'Y' then true when 'N' then false end as "ISADDEDHANDLING",
    "PAYMENTRULE",
    "DELIVERYCONFIRMATIONTYPE",
    "HOLDADDRESS_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
