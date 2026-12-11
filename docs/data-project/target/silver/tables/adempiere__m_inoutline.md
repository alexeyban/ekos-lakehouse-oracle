---
title: "ADEMPIERE__M_INOUTLINE"
order: 845
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.914412
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_INOUTLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.M_INOUTLINE](../../../source/tables/adempiere.m_inoutline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_INOUTLINE` |
| Relation | `silver_ADEMPIERE.M_INOUTLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_INOUTLINE.sql` |
| Materialized | table |
| Key | M_INOUTLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_INOUTLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_INOUTLINE.M_INOUTLINE_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."m_inoutline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_INOUTLINE.AD_CLIENT_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_INOUTLINE.AD_ORG_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_INOUTLINE.ISACTIVE](../../../source/tables/adempiere.m_inoutline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_INOUTLINE.CREATED](../../../source/tables/adempiere.m_inoutline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_INOUTLINE.CREATEDBY](../../../source/tables/adempiere.m_inoutline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_INOUTLINE.UPDATED](../../../source/tables/adempiere.m_inoutline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_INOUTLINE.UPDATEDBY](../../../source/tables/adempiere.m_inoutline.md) | `bronze."updatedby"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.M_INOUTLINE.LINE](../../../source/tables/adempiere.m_inoutline.md) | `bronze."line"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_INOUTLINE.DESCRIPTION](../../../source/tables/adempiere.m_inoutline.md) | `bronze."description"` |
| `M_INOUT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.M_INOUTLINE.M_INOUT_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."m_inout_id"` |
| `C_ORDERLINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.M_INOUTLINE.C_ORDERLINE_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."c_orderline_id"` |
| `M_LOCATOR_ID` | `bigint` |  | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_INOUTLINE.M_LOCATOR_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."m_locator_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_INOUTLINE.M_PRODUCT_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."m_product_id"` |
| `C_UOM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.M_INOUTLINE.C_UOM_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."c_uom_id"` |
| `MOVEMENTQTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.M_INOUTLINE.MOVEMENTQTY](../../../source/tables/adempiere.m_inoutline.md) | `bronze."movementqty"` |
| `ISINVOICED` | `boolean` |  | not_null | [ADEMPIERE.M_INOUTLINE.ISINVOICED](../../../source/tables/adempiere.m_inoutline.md) | `CASE bronze."isinvoiced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_INOUTLINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."m_attributesetinstance_id"` |
| `ISDESCRIPTION` | `boolean` |  | not_null | [ADEMPIERE.M_INOUTLINE.ISDESCRIPTION](../../../source/tables/adempiere.m_inoutline.md) | `CASE bronze."isdescription" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CONFIRMEDQTY` | `decimal(38,0)` |  |  | [ADEMPIERE.M_INOUTLINE.CONFIRMEDQTY](../../../source/tables/adempiere.m_inoutline.md) | `bronze."confirmedqty"` |
| `PICKEDQTY` | `decimal(38,0)` |  |  | [ADEMPIERE.M_INOUTLINE.PICKEDQTY](../../../source/tables/adempiere.m_inoutline.md) | `bronze."pickedqty"` |
| `SCRAPPEDQTY` | `decimal(38,0)` |  |  | [ADEMPIERE.M_INOUTLINE.SCRAPPEDQTY](../../../source/tables/adempiere.m_inoutline.md) | `bronze."scrappedqty"` |
| `TARGETQTY` | `decimal(38,0)` |  |  | [ADEMPIERE.M_INOUTLINE.TARGETQTY](../../../source/tables/adempiere.m_inoutline.md) | `bronze."targetqty"` |
| `REF_INOUTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_INOUTLINE.REF_INOUTLINE_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."ref_inoutline_id"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_INOUTLINE.PROCESSED](../../../source/tables/adempiere.m_inoutline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `QTYENTERED` | `decimal(38,0)` |  | not_null | [ADEMPIERE.M_INOUTLINE.QTYENTERED](../../../source/tables/adempiere.m_inoutline.md) | `bronze."qtyentered"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.M_INOUTLINE.C_CHARGE_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."c_charge_id"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.M_INOUTLINE.C_PROJECT_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."c_project_id"` |
| `C_PROJECTPHASE_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | [ADEMPIERE.M_INOUTLINE.C_PROJECTPHASE_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."c_projectphase_id"` |
| `C_PROJECTTASK_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | [ADEMPIERE.M_INOUTLINE.C_PROJECTTASK_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."c_projecttask_id"` |
| `C_CAMPAIGN_ID` | `bigint` |  | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | [ADEMPIERE.M_INOUTLINE.C_CAMPAIGN_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."c_campaign_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.M_INOUTLINE.C_ACTIVITY_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."c_activity_id"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_INOUTLINE.USER1_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.M_INOUTLINE.USER2_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."user2_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_INOUTLINE.AD_ORGTRX_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."ad_orgtrx_id"` |
| `M_RMALINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID" | [ADEMPIERE.M_INOUTLINE.M_RMALINE_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."m_rmaline_id"` |
| `REVERSALLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.M_INOUTLINE.REVERSALLINE_ID](../../../source/tables/adempiere.m_inoutline.md) | `bronze."reversalline_id"` |
| `M_INOUTLINE_UU` | `varchar` |  |  | [ADEMPIERE.M_INOUTLINE.M_INOUTLINE_UU](../../../source/tables/adempiere.m_inoutline.md) | `bronze."m_inoutline_uu"` |
| `QTYOVERRECEIPT` | `decimal(38,0)` |  |  | [ADEMPIERE.M_INOUTLINE.QTYOVERRECEIPT](../../../source/tables/adempiere.m_inoutline.md) | `bronze."qtyoverreceipt"` |
| `ISAUTOPRODUCE` | `boolean` |  |  | [ADEMPIERE.M_INOUTLINE.ISAUTOPRODUCE](../../../source/tables/adempiere.m_inoutline.md) | `CASE bronze."isautoproduce" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_INOUTLINE_ID` | unique | primary-key | the source's primary key | — |
| `M_INOUTLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_MINOUTLINE | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `M_INOUT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_MINOUTLINE | — |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_MINOUT | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MINOUTLINE | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MINOUTLINE | — |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_MINOUTLINE | — |
| `MOVEMENTQTY` | not_null | not-null | the source column is NOT NULL | — |
| `ISINVOICED` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST_MINOUTLINE | — |
| `ISDESCRIPTION` | not_null | not-null | the source column is NOT NULL | — |
| `REF_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_REF | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `QTYENTERED` | not_null | not-null | the source column is NOT NULL | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_MINOUTLINE | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_MINOUTLINE | — |
| `C_PROJECTPHASE_ID` | relationships → ADEMPIERE__C_PROJECTPHASE."C_PROJECTPHASE_ID" | foreign-key | foreign key C_PROJECTPHASE_MINOUTLINE | — |
| `C_PROJECTTASK_ID` | relationships → ADEMPIERE__C_PROJECTTASK."C_PROJECTTASK_ID" | foreign-key | foreign key CPROJECTTASK_MINOUTLINE | — |
| `C_CAMPAIGN_ID` | relationships → ADEMPIERE__C_CAMPAIGN."C_CAMPAIGN_ID" | foreign-key | foreign key CCAMPAIGN_MINOUTLINE | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_MINOUTLINE | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENRVALUEUSER1_MINOUTLINE | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENRVALUEUSER2_MINOUTLINE | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_MINOUTLINE | — |
| `M_RMALINE_ID` | relationships → ADEMPIERE__M_RMALINE."M_RMALINE_ID" | foreign-key | foreign key MRMALINE_MINOUTLINE | — |
| `REVERSALLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key REVERSALLINE_MINOUTLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_INOUTLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_INOUTLINE') }}
)

select
    "M_INOUTLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "LINE",
    "DESCRIPTION",
    "M_INOUT_ID",
    "C_ORDERLINE_ID",
    "M_LOCATOR_ID",
    "M_PRODUCT_ID",
    "C_UOM_ID",
    "MOVEMENTQTY",
    case "ISINVOICED" when 'Y' then true when 'N' then false end as "ISINVOICED",
    "M_ATTRIBUTESETINSTANCE_ID",
    case "ISDESCRIPTION" when 'Y' then true when 'N' then false end as "ISDESCRIPTION",
    "CONFIRMEDQTY",
    "PICKEDQTY",
    "SCRAPPEDQTY",
    "TARGETQTY",
    "REF_INOUTLINE_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "QTYENTERED",
    "C_CHARGE_ID",
    "C_PROJECT_ID",
    "C_PROJECTPHASE_ID",
    "C_PROJECTTASK_ID",
    "C_CAMPAIGN_ID",
    "C_ACTIVITY_ID",
    "USER1_ID",
    "USER2_ID",
    "AD_ORGTRX_ID",
    "M_RMALINE_ID",
    "REVERSALLINE_ID",
    "M_INOUTLINE_UU",
    "QTYOVERRECEIPT",
    case "ISAUTOPRODUCE" when 'Y' then true when 'N' then false end as "ISAUTOPRODUCE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
