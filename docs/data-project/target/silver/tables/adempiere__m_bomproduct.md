---
title: "ADEMPIERE__M_BOMPRODUCT"
order: 816
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.8ae5b0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_BOMPRODUCT

|  |  |
|---|---|
| Source | [ADEMPIERE.M_BOMPRODUCT](../../../source/tables/adempiere.m_bomproduct.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_BOMPRODUCT` |
| Relation | `silver_ADEMPIERE.M_BOMPRODUCT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_BOMPRODUCT.sql` |
| Materialized | table |
| Key | M_BOMPRODUCT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_BOMPRODUCT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_BOMPRODUCT.M_BOMPRODUCT_ID](../../../source/tables/adempiere.m_bomproduct.md) | `latest."m_bomproduct_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.AD_CLIENT_ID](../../../source/tables/adempiere.m_bomproduct.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.AD_ORG_ID](../../../source/tables/adempiere.m_bomproduct.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.ISACTIVE](../../../source/tables/adempiere.m_bomproduct.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.CREATED](../../../source/tables/adempiere.m_bomproduct.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.CREATEDBY](../../../source/tables/adempiere.m_bomproduct.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.UPDATED](../../../source/tables/adempiere.m_bomproduct.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.UPDATEDBY](../../../source/tables/adempiere.m_bomproduct.md) | `latest."updatedby"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.LINE](../../../source/tables/adempiere.m_bomproduct.md) | `latest."line"` |
| `M_BOM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_BOM."M_BOM_ID" | [ADEMPIERE.M_BOMPRODUCT.M_BOM_ID](../../../source/tables/adempiere.m_bomproduct.md) | `latest."m_bom_id"` |
| `BOMPRODUCTTYPE` | `varchar` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.BOMPRODUCTTYPE](../../../source/tables/adempiere.m_bomproduct.md) | `latest."bomproducttype"` |
| `ISPHANTOM` | `boolean` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.ISPHANTOM](../../../source/tables/adempiere.m_bomproduct.md) | `CASE latest."isphantom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCTBOM_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_BOMPRODUCT.M_PRODUCTBOM_ID](../../../source/tables/adempiere.m_bomproduct.md) | `latest."m_productbom_id"` |
| `M_CHANGENOTICE_ID` | `bigint` |  | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | [ADEMPIERE.M_BOMPRODUCT.M_CHANGENOTICE_ID](../../../source/tables/adempiere.m_bomproduct.md) | `latest."m_changenotice_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_BOMPRODUCT.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_bomproduct.md) | `latest."m_attributesetinstance_id"` |
| `M_BOMALTERNATIVE_ID` | `bigint` |  | relationships → ADEMPIERE__M_BOMALTERNATIVE."M_BOMALTERNATIVE_ID" | [ADEMPIERE.M_BOMPRODUCT.M_BOMALTERNATIVE_ID](../../../source/tables/adempiere.m_bomproduct.md) | `latest."m_bomalternative_id"` |
| `BOMQTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.BOMQTY](../../../source/tables/adempiere.m_bomproduct.md) | `latest."bomqty"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_BOMPRODUCT.DESCRIPTION](../../../source/tables/adempiere.m_bomproduct.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.M_BOMPRODUCT.HELP](../../../source/tables/adempiere.m_bomproduct.md) | `latest."help"` |
| `M_PRODUCTOPERATION_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCTOPERATION."M_PRODUCTOPERATION_ID" | [ADEMPIERE.M_BOMPRODUCT.M_PRODUCTOPERATION_ID](../../../source/tables/adempiere.m_bomproduct.md) | `latest."m_productoperation_id"` |
| `SEQNO` | `bigint` |  |  | [ADEMPIERE.M_BOMPRODUCT.SEQNO](../../../source/tables/adempiere.m_bomproduct.md) | `latest."seqno"` |
| `LEADTIMEOFFSET` | `bigint` |  | not_null | [ADEMPIERE.M_BOMPRODUCT.LEADTIMEOFFSET](../../../source/tables/adempiere.m_bomproduct.md) | `latest."leadtimeoffset"` |
| `M_BOMPRODUCT_UU` | `varchar` |  |  | [ADEMPIERE.M_BOMPRODUCT.M_BOMPRODUCT_UU](../../../source/tables/adempiere.m_bomproduct.md) | `latest."m_bomproduct_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_BOMPRODUCT_ID` | unique | primary-key | the source's primary key | — |
| `M_BOMPRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `M_BOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_BOM_ID` | relationships → ADEMPIERE__M_BOM."M_BOM_ID" | foreign-key | foreign key MBOM_MBOMPRODUCT | — |
| `BOMPRODUCTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ISPHANTOM` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCTBOM_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MBOMPRODUCT | — |
| `M_CHANGENOTICE_ID` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | foreign-key | foreign key MCN_MBOMPRODUCT | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MASI_MBOMPRODUCT | — |
| `M_BOMALTERNATIVE_ID` | relationships → ADEMPIERE__M_BOMALTERNATIVE."M_BOMALTERNATIVE_ID" | foreign-key | foreign key MBOMALTERNATIVE_MBOMPRODUCT | — |
| `BOMQTY` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCTOPERATION_ID` | relationships → ADEMPIERE__M_PRODUCTOPERATION."M_PRODUCTOPERATION_ID" | foreign-key | foreign key MPRODUCTOP_MBOMPRODUCT | — |
| `LEADTIMEOFFSET` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_BOMPRODUCT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_BOMPRODUCT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_BOMPRODUCT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_BOMPRODUCT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "LINE",
    "M_BOM_ID",
    "BOMPRODUCTTYPE",
    case "ISPHANTOM" when 'Y' then true when 'N' then false end as "ISPHANTOM",
    "M_PRODUCTBOM_ID",
    "M_CHANGENOTICE_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_BOMALTERNATIVE_ID",
    "BOMQTY",
    "DESCRIPTION",
    "HELP",
    "M_PRODUCTOPERATION_ID",
    "SEQNO",
    "LEADTIMEOFFSET",
    "M_BOMPRODUCT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
