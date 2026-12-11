---
title: "ADEMPIERE__DD_ORDERLINE"
order: 744
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.37f3df
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__DD_ORDERLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.DD_ORDERLINE](../../../source/tables/adempiere.dd_orderline.md) |
| Bronze | `bronze_idem_ADEMPIERE.DD_ORDERLINE` |
| Relation | `silver_ADEMPIERE.DD_ORDERLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__DD_ORDERLINE.sql` |
| Materialized | table |
| Key | DD_ORDERLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.DD_ORDERLINE.LINE](../../../source/tables/adempiere.dd_orderline.md) | `bronze."line"` |
| `QTYINTRANSIT` | `decimal(38,10)` |  |  | [ADEMPIERE.DD_ORDERLINE.QTYINTRANSIT](../../../source/tables/adempiere.dd_orderline.md) | `bronze."qtyintransit"` |
| `QTYORDERED` | `decimal(38,10)` |  | not_null | [ADEMPIERE.DD_ORDERLINE.QTYORDERED](../../../source/tables/adempiere.dd_orderline.md) | `bronze."qtyordered"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.DD_ORDERLINE.M_PRODUCT_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."m_product_id"` |
| `DD_ORDER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID" | [ADEMPIERE.DD_ORDERLINE.DD_ORDER_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."dd_order_id"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.DD_ORDERLINE.C_CHARGE_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."c_charge_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.DD_ORDERLINE.C_PROJECT_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."c_project_id"` |
| `C_UOM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.DD_ORDERLINE.C_UOM_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."c_uom_id"` |
| `CONFIRMEDQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.DD_ORDERLINE.CONFIRMEDQTY](../../../source/tables/adempiere.dd_orderline.md) | `bronze."confirmedqty"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.DD_ORDERLINE.CREATED](../../../source/tables/adempiere.dd_orderline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.DD_ORDERLINE.CREATEDBY](../../../source/tables/adempiere.dd_orderline.md) | `bronze."createdby"` |
| `DD_ORDERLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.DD_ORDERLINE.DD_ORDERLINE_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."dd_orderline_id"` |
| `DATEDELIVERED` | `timestamp(6)` |  |  | [ADEMPIERE.DD_ORDERLINE.DATEDELIVERED](../../../source/tables/adempiere.dd_orderline.md) | `bronze."datedelivered"` |
| `DATEORDERED` | `timestamp(6)` |  |  | [ADEMPIERE.DD_ORDERLINE.DATEORDERED](../../../source/tables/adempiere.dd_orderline.md) | `bronze."dateordered"` |
| `DATEPROMISED` | `timestamp(6)` |  |  | [ADEMPIERE.DD_ORDERLINE.DATEPROMISED](../../../source/tables/adempiere.dd_orderline.md) | `bronze."datepromised"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.DD_ORDERLINE.DESCRIPTION](../../../source/tables/adempiere.dd_orderline.md) | `bronze."description"` |
| `FREIGHTAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.DD_ORDERLINE.FREIGHTAMT](../../../source/tables/adempiere.dd_orderline.md) | `bronze."freightamt"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.DD_ORDERLINE.ISACTIVE](../../../source/tables/adempiere.dd_orderline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDESCRIPTION` | `boolean` |  | not_null | [ADEMPIERE.DD_ORDERLINE.ISDESCRIPTION](../../../source/tables/adempiere.dd_orderline.md) | `CASE bronze."isdescription" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINVOICED` | `boolean` |  | not_null | [ADEMPIERE.DD_ORDERLINE.ISINVOICED](../../../source/tables/adempiere.dd_orderline.md) | `CASE bronze."isinvoiced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LINENETAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.DD_ORDERLINE.LINENETAMT](../../../source/tables/adempiere.dd_orderline.md) | `bronze."linenetamt"` |
| `M_ATTRIBUTESETINSTANCETO_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.DD_ORDERLINE.M_ATTRIBUTESETINSTANCETO_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."m_attributesetinstanceto_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.DD_ORDERLINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."m_attributesetinstance_id"` |
| `M_LOCATORTO_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.DD_ORDERLINE.M_LOCATORTO_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."m_locatorto_id"` |
| `M_LOCATOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.DD_ORDERLINE.M_LOCATOR_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."m_locator_id"` |
| `PICKEDQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.DD_ORDERLINE.PICKEDQTY](../../../source/tables/adempiere.dd_orderline.md) | `bronze."pickedqty"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.DD_ORDERLINE.PROCESSED](../../../source/tables/adempiere.dd_orderline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTYDELIVERED` | `decimal(38,10)` |  |  | [ADEMPIERE.DD_ORDERLINE.QTYDELIVERED](../../../source/tables/adempiere.dd_orderline.md) | `bronze."qtydelivered"` |
| `QTYENTERED` | `decimal(38,10)` |  | not_null | [ADEMPIERE.DD_ORDERLINE.QTYENTERED](../../../source/tables/adempiere.dd_orderline.md) | `bronze."qtyentered"` |
| `QTYRESERVED` | `decimal(38,10)` |  |  | [ADEMPIERE.DD_ORDERLINE.QTYRESERVED](../../../source/tables/adempiere.dd_orderline.md) | `bronze."qtyreserved"` |
| `SCRAPPEDQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.DD_ORDERLINE.SCRAPPEDQTY](../../../source/tables/adempiere.dd_orderline.md) | `bronze."scrappedqty"` |
| `TARGETQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.DD_ORDERLINE.TARGETQTY](../../../source/tables/adempiere.dd_orderline.md) | `bronze."targetqty"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.DD_ORDERLINE.UPDATED](../../../source/tables/adempiere.dd_orderline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.DD_ORDERLINE.UPDATEDBY](../../../source/tables/adempiere.dd_orderline.md) | `bronze."updatedby"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.DD_ORDERLINE.USER1_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."user1_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.DD_ORDERLINE.AD_CLIENT_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."ad_client_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.DD_ORDERLINE.USER2_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."user2_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.DD_ORDERLINE.AD_ORGTRX_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."ad_orgtrx_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.DD_ORDERLINE.AD_ORG_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."ad_org_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.DD_ORDERLINE.C_ACTIVITY_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."c_activity_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.DD_ORDERLINE.C_CAMPAIGN_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."c_campaign_id"` |
| `M_SHIPPER_ID` | `bigint` |  | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | [ADEMPIERE.DD_ORDERLINE.M_SHIPPER_ID](../../../source/tables/adempiere.dd_orderline.md) | `bronze."m_shipper_id"` |
| `DD_ORDERLINE_UU` | `varchar` |  |  | [ADEMPIERE.DD_ORDERLINE.DD_ORDERLINE_UU](../../../source/tables/adempiere.dd_orderline.md) | `bronze."dd_orderline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `QTYORDERED` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_DDORDERLINE | — |
| `DD_ORDER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `DD_ORDER_ID` | relationships → ADEMPIERE__DD_ORDER."DD_ORDER_ID" | foreign-key | foreign key DDORDER_DDORDERLINE | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_DDORDERLINE | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_DDORDERLINE | — |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_DDORDERLINE | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DD_ORDERLINE_ID` | unique | primary-key | the source's primary key | — |
| `DD_ORDERLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISDESCRIPTION` | not_null | not-null | the source column is NOT NULL | — |
| `ISINVOICED` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCETO_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCETO_DDORDE | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_DDORDERL | — |
| `M_LOCATORTO_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATORTO_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATORTO_DDORDERLINE | — |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_DDORDERLINE | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `QTYENTERED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER1_DDORDERLINE | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key USER2_DDORDERLINE | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_DDORDERLINE | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_DDORDERLINE | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_DDORDERLINE | — |
| `M_SHIPPER_ID` | relationships → ADEMPIERE__M_SHIPPER."M_SHIPPER_ID" | foreign-key | foreign key MSHIPPER_DDORDERLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='DD_ORDERLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'DD_ORDERLINE') }}
)

select
    "LINE",
    "QTYINTRANSIT",
    "QTYORDERED",
    "M_PRODUCT_ID",
    "DD_ORDER_ID",
    "C_CHARGE_ID",
    "C_PROJECT_ID",
    "C_UOM_ID",
    "CONFIRMEDQTY",
    "CREATED",
    "CREATEDBY",
    "DD_ORDERLINE_ID",
    "DATEDELIVERED",
    "DATEORDERED",
    "DATEPROMISED",
    "DESCRIPTION",
    "FREIGHTAMT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISDESCRIPTION" when 'Y' then true when 'N' then false end as "ISDESCRIPTION",
    case "ISINVOICED" when 'Y' then true when 'N' then false end as "ISINVOICED",
    "LINENETAMT",
    "M_ATTRIBUTESETINSTANCETO_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_LOCATORTO_ID",
    "M_LOCATOR_ID",
    "PICKEDQTY",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "QTYDELIVERED",
    "QTYENTERED",
    "QTYRESERVED",
    "SCRAPPEDQTY",
    "TARGETQTY",
    "UPDATED",
    "UPDATEDBY",
    "USER1_ID",
    "AD_CLIENT_ID",
    "USER2_ID",
    "AD_ORGTRX_ID",
    "AD_ORG_ID",
    "C_ACTIVITY_ID",
    "C_CAMPAIGN_ID",
    "M_SHIPPER_ID",
    "DD_ORDERLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
