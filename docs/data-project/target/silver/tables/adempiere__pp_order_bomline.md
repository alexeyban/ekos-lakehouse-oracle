---
title: "ADEMPIERE__PP_ORDER_BOMLINE"
order: 963
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.9d398b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_ORDER_BOMLINE

The silver table `silver_ADEMPIERE.PP_ORDER_BOMLINE` holds the source table `ADEMPIERE.PP_ORDER_BOMLINE` cleaned and typed for use: 44 column(s) checked by 36 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_ORDER_BOMLINE](../../../source/data-model/pp/pp_order_bomline.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_ORDER_BOMLINE` |
| Relation | `silver_ADEMPIERE.PP_ORDER_BOMLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_ORDER_BOMLINE.sql` |
| Materialized | table |
| Key | PP_ORDER_BOMLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOMLINE.DESCRIPTION](../../../source/data-model/pp/pp_order_bomline.md) | `latest."description"` |
| `FEATURE` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOMLINE.FEATURE](../../../source/data-model/pp/pp_order_bomline.md) | `latest."feature"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_ORDER_BOMLINE.M_PRODUCT_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."m_product_id"` |
| `BACKFLUSHGROUP` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOMLINE.BACKFLUSHGROUP](../../../source/data-model/pp/pp_order_bomline.md) | `latest."backflushgroup"` |
| `C_UOM_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.PP_ORDER_BOMLINE.C_UOM_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."c_uom_id"` |
| `COMPONENTTYPE` | `varchar` | accepted values `BY` By-Product, `CO` Component, `CP` Co-Product, `OP` Option, `PH` Phantom, `PK` Packing, `PL` Planning, `TL` Tools, `VA` Variant | [ADEMPIERE.PP_ORDER_BOMLINE.COMPONENTTYPE](../../../source/data-model/pp/pp_order_bomline.md) | `latest."componenttype"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.CREATED](../../../source/data-model/pp/pp_order_bomline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.CREATEDBY](../../../source/data-model/pp/pp_order_bomline.md) | `latest."createdby"` |
| `DATEDELIVERED` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER_BOMLINE.DATEDELIVERED](../../../source/data-model/pp/pp_order_bomline.md) | `latest."datedelivered"` |
| `FORECAST` | `decimal(38,0)` |  | [ADEMPIERE.PP_ORDER_BOMLINE.FORECAST](../../../source/data-model/pp/pp_order_bomline.md) | `latest."forecast"` |
| `HELP` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOMLINE.HELP](../../../source/data-model/pp/pp_order_bomline.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.ISACTIVE](../../../source/data-model/pp/pp_order_bomline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCRITICAL` | `boolean` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.ISCRITICAL](../../../source/data-model/pp/pp_order_bomline.md) | `CASE latest."iscritical" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISQTYPERCENTAGE` | `boolean` |  | [ADEMPIERE.PP_ORDER_BOMLINE.ISQTYPERCENTAGE](../../../source/data-model/pp/pp_order_bomline.md) | `CASE latest."isqtypercentage" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSUEMETHOD` | `varchar` | accepted values `0` Issue, `1` Backflush, `2` Floor Stock | [ADEMPIERE.PP_ORDER_BOMLINE.ISSUEMETHOD](../../../source/data-model/pp/pp_order_bomline.md) | `latest."issuemethod"` |
| `LEADTIMEOFFSET` | `bigint` |  | [ADEMPIERE.PP_ORDER_BOMLINE.LEADTIMEOFFSET](../../../source/data-model/pp/pp_order_bomline.md) | `latest."leadtimeoffset"` |
| `LINE` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.LINE](../../../source/data-model/pp/pp_order_bomline.md) | `latest."line"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.PP_ORDER_BOMLINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."m_attributesetinstance_id"` |
| `M_CHANGENOTICE_ID` | `bigint` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | [ADEMPIERE.PP_ORDER_BOMLINE.M_CHANGENOTICE_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."m_changenotice_id"` |
| `M_LOCATOR_ID` | `bigint` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.PP_ORDER_BOMLINE.M_LOCATOR_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."m_locator_id"` |
| `M_WAREHOUSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.PP_ORDER_BOMLINE.M_WAREHOUSE_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."m_warehouse_id"` |
| `PP_ORDER_BOMLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_ORDER_BOMLINE.PP_ORDER_BOMLINE_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."pp_order_bomline_id"` |
| `PP_ORDER_BOM_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER_BOM."PP_ORDER_BOM_ID" | [ADEMPIERE.PP_ORDER_BOMLINE.PP_ORDER_BOM_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."pp_order_bom_id"` |
| `PP_ORDER_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | [ADEMPIERE.PP_ORDER_BOMLINE.PP_ORDER_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."pp_order_id"` |
| `QTYBOM` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.QTYBOM](../../../source/data-model/pp/pp_order_bomline.md) | `latest."qtybom"` |
| `QTYBATCH` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.QTYBATCH](../../../source/data-model/pp/pp_order_bomline.md) | `latest."qtybatch"` |
| `QTYDELIVERED` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.QTYDELIVERED](../../../source/data-model/pp/pp_order_bomline.md) | `latest."qtydelivered"` |
| `QTYENTERED` | `decimal(38,0)` |  | [ADEMPIERE.PP_ORDER_BOMLINE.QTYENTERED](../../../source/data-model/pp/pp_order_bomline.md) | `latest."qtyentered"` |
| `QTYPOST` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.QTYPOST](../../../source/data-model/pp/pp_order_bomline.md) | `latest."qtypost"` |
| `QTYREJECT` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.QTYREJECT](../../../source/data-model/pp/pp_order_bomline.md) | `latest."qtyreject"` |
| `QTYREQUIERED` | `decimal(38,8)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.QTYREQUIERED](../../../source/data-model/pp/pp_order_bomline.md) | `latest."qtyrequiered"` |
| `QTYRESERVED` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.QTYRESERVED](../../../source/data-model/pp/pp_order_bomline.md) | `latest."qtyreserved"` |
| `QTYSCRAP` | `decimal(38,0)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.QTYSCRAP](../../../source/data-model/pp/pp_order_bomline.md) | `latest."qtyscrap"` |
| `SCRAP` | `decimal(38,0)` |  | [ADEMPIERE.PP_ORDER_BOMLINE.SCRAP](../../../source/data-model/pp/pp_order_bomline.md) | `latest."scrap"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.UPDATED](../../../source/data-model/pp/pp_order_bomline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.UPDATEDBY](../../../source/data-model/pp/pp_order_bomline.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.VALIDFROM](../../../source/data-model/pp/pp_order_bomline.md) | `latest."validfrom"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.AD_CLIENT_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."ad_client_id"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.PP_ORDER_BOMLINE.VALIDTO](../../../source/data-model/pp/pp_order_bomline.md) | `latest."validto"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_ORDER_BOMLINE.AD_ORG_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."ad_org_id"` |
| `ASSAY` | `decimal(38,0)` |  | [ADEMPIERE.PP_ORDER_BOMLINE.ASSAY](../../../source/data-model/pp/pp_order_bomline.md) | `latest."assay"` |
| `AD_USER_ID` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.PP_ORDER_BOMLINE.AD_USER_ID](../../../source/data-model/pp/pp_order_bomline.md) | `latest."ad_user_id"` |
| `COSTALLOCATIONPERC` | `decimal(38,0)` |  | [ADEMPIERE.PP_ORDER_BOMLINE.COSTALLOCATIONPERC](../../../source/data-model/pp/pp_order_bomline.md) | `latest."costallocationperc"` |
| `PP_ORDER_BOMLINE_UU` | `varchar` |  | [ADEMPIERE.PP_ORDER_BOMLINE.PP_ORDER_BOMLINE_UU](../../../source/data-model/pp/pp_order_bomline.md) | `latest."pp_order_bomline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPORDERBOMLINE |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_PPORDERBOMLINE |
| `COMPONENTTYPE` | accepted values `BY` By-Product, `CO` Component, `CP` Co-Product, `OP` Option, `PH` Phantom, `PK` Packing, `PL` Planning, `TL` Tools, `VA` Variant | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISCRITICAL` | not_null | not-null | the source column is NOT NULL |
| `ISSUEMETHOD` | accepted values `0` Issue, `1` Backflush, `2` Floor Stock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_PPORDBL |
| `M_CHANGENOTICE_ID` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | foreign-key | foreign key MCHANGENOTICE_PPORDERBOMLINE |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_PPORDERBOMLINE |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_PPORDERBOMLINE |
| `PP_ORDER_BOMLINE_ID` | unique | primary-key | the source's primary key |
| `PP_ORDER_BOMLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_BOM_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_BOM_ID` | relationships → ADEMPIERE__PP_ORDER_BOM."PP_ORDER_BOM_ID" | foreign-key | foreign key PPORDERBOM_PPORDERBOMLINE |
| `PP_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_ORDER_ID` | relationships → ADEMPIERE__PP_ORDER."PP_ORDER_ID" | foreign-key | foreign key PPORDER_PPORDERBOMLINE |
| `QTYBOM` | not_null | not-null | the source column is NOT NULL |
| `QTYBATCH` | not_null | not-null | the source column is NOT NULL |
| `QTYDELIVERED` | not_null | not-null | the source column is NOT NULL |
| `QTYPOST` | not_null | not-null | the source column is NOT NULL |
| `QTYREJECT` | not_null | not-null | the source column is NOT NULL |
| `QTYREQUIERED` | not_null | not-null | the source column is NOT NULL |
| `QTYRESERVED` | not_null | not-null | the source column is NOT NULL |
| `QTYSCRAP` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALIDFROM` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_PPORDERBOMLINE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_ORDER_BOMLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_ORDER_BOMLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_ORDER_BOMLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "DESCRIPTION",
    "FEATURE",
    "M_PRODUCT_ID",
    "BACKFLUSHGROUP",
    "C_UOM_ID",
    "COMPONENTTYPE",
    "CREATED",
    "CREATEDBY",
    "DATEDELIVERED",
    "FORECAST",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISCRITICAL" when 'Y' then true when 'N' then false end as "ISCRITICAL",
    case "ISQTYPERCENTAGE" when 'Y' then true when 'N' then false end as "ISQTYPERCENTAGE",
    "ISSUEMETHOD",
    "LEADTIMEOFFSET",
    "LINE",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_CHANGENOTICE_ID",
    "M_LOCATOR_ID",
    "M_WAREHOUSE_ID",
    "PP_ORDER_BOMLINE_ID",
    "PP_ORDER_BOM_ID",
    "PP_ORDER_ID",
    "QTYBOM",
    "QTYBATCH",
    "QTYDELIVERED",
    "QTYENTERED",
    "QTYPOST",
    "QTYREJECT",
    "QTYREQUIERED",
    "QTYRESERVED",
    "QTYSCRAP",
    "SCRAP",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "AD_CLIENT_ID",
    "VALIDTO",
    "AD_ORG_ID",
    "ASSAY",
    "AD_USER_ID",
    "COSTALLOCATIONPERC",
    "PP_ORDER_BOMLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
