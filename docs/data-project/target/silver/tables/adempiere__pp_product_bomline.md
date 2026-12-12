---
title: "ADEMPIERE__PP_PRODUCT_BOMLINE"
order: 975
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.9d4493
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PP_PRODUCT_BOMLINE

The silver table `silver_ADEMPIERE.PP_PRODUCT_BOMLINE` holds the source table `ADEMPIERE.PP_PRODUCT_BOMLINE` cleaned and typed for use: 32 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PP_PRODUCT_BOMLINE](../../../source/data-model/pp/pp_product_bomline.md) |
| Bronze | `bronze_idem_ADEMPIERE.PP_PRODUCT_BOMLINE` |
| Relation | `silver_ADEMPIERE.PP_PRODUCT_BOMLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PP_PRODUCT_BOMLINE.sql` |
| Materialized | table |
| Key | PP_PRODUCT_BOMLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `FEATURE` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.FEATURE](../../../source/data-model/pp/pp_product_bomline.md) | `latest."feature"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_BOMLINE.AD_ORG_ID](../../../source/data-model/pp/pp_product_bomline.md) | `latest."ad_org_id"` |
| `ASSAY` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.ASSAY](../../../source/data-model/pp/pp_product_bomline.md) | `latest."assay"` |
| `BACKFLUSHGROUP` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.BACKFLUSHGROUP](../../../source/data-model/pp/pp_product_bomline.md) | `latest."backflushgroup"` |
| `C_UOM_ID` | `bigint` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.PP_PRODUCT_BOMLINE.C_UOM_ID](../../../source/data-model/pp/pp_product_bomline.md) | `latest."c_uom_id"` |
| `COMPONENTTYPE` | `varchar` | accepted values `BY` By-Product, `CO` Component, `CP` Co-Product, `OP` Option, `PH` Phantom, `PK` Packing, `PL` Planning, `TL` Tools, `VA` Variant | [ADEMPIERE.PP_PRODUCT_BOMLINE.COMPONENTTYPE](../../../source/data-model/pp/pp_product_bomline.md) | `latest."componenttype"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_PRODUCT_BOMLINE.CREATED](../../../source/data-model/pp/pp_product_bomline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_BOMLINE.CREATEDBY](../../../source/data-model/pp/pp_product_bomline.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.DESCRIPTION](../../../source/data-model/pp/pp_product_bomline.md) | `latest."description"` |
| `FORECAST` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.FORECAST](../../../source/data-model/pp/pp_product_bomline.md) | `latest."forecast"` |
| `HELP` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.HELP](../../../source/data-model/pp/pp_product_bomline.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PP_PRODUCT_BOMLINE.ISACTIVE](../../../source/data-model/pp/pp_product_bomline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCRITICAL` | `boolean` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.ISCRITICAL](../../../source/data-model/pp/pp_product_bomline.md) | `CASE latest."iscritical" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISQTYPERCENTAGE` | `boolean` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.ISQTYPERCENTAGE](../../../source/data-model/pp/pp_product_bomline.md) | `CASE latest."isqtypercentage" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSUEMETHOD` | `varchar` | accepted values `0` Issue, `1` Backflush, `2` Floor Stock | [ADEMPIERE.PP_PRODUCT_BOMLINE.ISSUEMETHOD](../../../source/data-model/pp/pp_product_bomline.md) | `latest."issuemethod"` |
| `LEADTIMEOFFSET` | `bigint` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.LEADTIMEOFFSET](../../../source/data-model/pp/pp_product_bomline.md) | `latest."leadtimeoffset"` |
| `LINE` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_BOMLINE.LINE](../../../source/data-model/pp/pp_product_bomline.md) | `latest."line"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.PP_PRODUCT_BOMLINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/pp/pp_product_bomline.md) | `latest."m_attributesetinstance_id"` |
| `M_CHANGENOTICE_ID` | `bigint` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | [ADEMPIERE.PP_PRODUCT_BOMLINE.M_CHANGENOTICE_ID](../../../source/data-model/pp/pp_product_bomline.md) | `latest."m_changenotice_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.PP_PRODUCT_BOMLINE.M_PRODUCT_ID](../../../source/data-model/pp/pp_product_bomline.md) | `latest."m_product_id"` |
| `PP_PRODUCT_BOMLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.PP_PRODUCT_BOMLINE.PP_PRODUCT_BOMLINE_ID](../../../source/data-model/pp/pp_product_bomline.md) | `latest."pp_product_bomline_id"` |
| `PP_PRODUCT_BOM_ID` | `bigint` | not_null, relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | [ADEMPIERE.PP_PRODUCT_BOMLINE.PP_PRODUCT_BOM_ID](../../../source/data-model/pp/pp_product_bomline.md) | `latest."pp_product_bom_id"` |
| `QTYBOM` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.QTYBOM](../../../source/data-model/pp/pp_product_bomline.md) | `latest."qtybom"` |
| `QTYBATCH` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.QTYBATCH](../../../source/data-model/pp/pp_product_bomline.md) | `latest."qtybatch"` |
| `SCRAP` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.SCRAP](../../../source/data-model/pp/pp_product_bomline.md) | `latest."scrap"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PP_PRODUCT_BOMLINE.UPDATED](../../../source/data-model/pp/pp_product_bomline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_BOMLINE.UPDATEDBY](../../../source/data-model/pp/pp_product_bomline.md) | `latest."updatedby"` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.VALIDFROM](../../../source/data-model/pp/pp_product_bomline.md) | `latest."validfrom"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PP_PRODUCT_BOMLINE.AD_CLIENT_ID](../../../source/data-model/pp/pp_product_bomline.md) | `latest."ad_client_id"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.VALIDTO](../../../source/data-model/pp/pp_product_bomline.md) | `latest."validto"` |
| `COSTALLOCATIONPERC` | `decimal(38,0)` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.COSTALLOCATIONPERC](../../../source/data-model/pp/pp_product_bomline.md) | `latest."costallocationperc"` |
| `PP_PRODUCT_BOMLINE_UU` | `varchar` |  | [ADEMPIERE.PP_PRODUCT_BOMLINE.PP_PRODUCT_BOMLINE_UU](../../../source/data-model/pp/pp_product_bomline.md) | `latest."pp_product_bomline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_PPPRODUCTBOMLINE |
| `COMPONENTTYPE` | accepted values `BY` By-Product, `CO` Component, `CP` Co-Product, `OP` Option, `PH` Phantom, `PK` Packing, `PL` Planning, `TL` Tools, `VA` Variant | code-list | the application model's list (code-declared; the dictionary can add values) |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISSUEMETHOD` | accepted values `0` Issue, `1` Backflush, `2` Floor Stock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_PPPRODBL |
| `M_CHANGENOTICE_ID` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | foreign-key | foreign key MCHANGENOTICE_PPPRODUCTBOMLINE |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_PPPRODUCTBOMLINE |
| `PP_PRODUCT_BOMLINE_ID` | unique | primary-key | the source's primary key |
| `PP_PRODUCT_BOMLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_PRODUCT_BOM_ID` | not_null | not-null | the source column is NOT NULL |
| `PP_PRODUCT_BOM_ID` | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | foreign-key | foreign key PPPRODUCTBOM_PPPRODUCTBOMLINE |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PP_PRODUCT_BOMLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PP_PRODUCT_BOMLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PP_PRODUCT_BOMLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "FEATURE",
    "AD_ORG_ID",
    "ASSAY",
    "BACKFLUSHGROUP",
    "C_UOM_ID",
    "COMPONENTTYPE",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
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
    "M_PRODUCT_ID",
    "PP_PRODUCT_BOMLINE_ID",
    "PP_PRODUCT_BOM_ID",
    "QTYBOM",
    "QTYBATCH",
    "SCRAP",
    "UPDATED",
    "UPDATEDBY",
    "VALIDFROM",
    "AD_CLIENT_ID",
    "VALIDTO",
    "COSTALLOCATIONPERC",
    "PP_PRODUCT_BOMLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
