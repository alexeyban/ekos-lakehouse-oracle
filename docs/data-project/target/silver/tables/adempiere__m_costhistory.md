---
title: "ADEMPIERE__M_COSTHISTORY"
order: 824
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.52742e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_COSTHISTORY

|  |  |
|---|---|
| Source | [ADEMPIERE.M_COSTHISTORY](../../../source/tables/adempiere.m_costhistory.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_COSTHISTORY` |
| Relation | `silver_ADEMPIERE.M_COSTHISTORY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_COSTHISTORY.sql` |
| Materialized | table |
| Key | M_COSTHISTORY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_COSTHISTORY.AD_CLIENT_ID](../../../source/tables/adempiere.m_costhistory.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_COSTHISTORY.AD_ORG_ID](../../../source/tables/adempiere.m_costhistory.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_COSTHISTORY.CREATED](../../../source/tables/adempiere.m_costhistory.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_COSTHISTORY.CREATEDBY](../../../source/tables/adempiere.m_costhistory.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_COSTHISTORY.ISACTIVE](../../../source/tables/adempiere.m_costhistory.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_COSTHISTORY.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_costhistory.md) | `latest."m_attributesetinstance_id"` |
| `M_COSTDETAIL_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_COSTDETAIL."M_COSTDETAIL_ID" | [ADEMPIERE.M_COSTHISTORY.M_COSTDETAIL_ID](../../../source/tables/adempiere.m_costhistory.md) | `latest."m_costdetail_id"` |
| `M_COSTELEMENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | [ADEMPIERE.M_COSTHISTORY.M_COSTELEMENT_ID](../../../source/tables/adempiere.m_costhistory.md) | `latest."m_costelement_id"` |
| `M_COSTHISTORY_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_COSTHISTORY.M_COSTHISTORY_ID](../../../source/tables/adempiere.m_costhistory.md) | `latest."m_costhistory_id"` |
| `M_COSTHISTORY_UU` | `varchar` |  | not_null | [ADEMPIERE.M_COSTHISTORY.M_COSTHISTORY_UU](../../../source/tables/adempiere.m_costhistory.md) | `latest."m_costhistory_uu"` |
| `M_COSTTYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID" | [ADEMPIERE.M_COSTHISTORY.M_COSTTYPE_ID](../../../source/tables/adempiere.m_costhistory.md) | `latest."m_costtype_id"` |
| `NEWCAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_COSTHISTORY.NEWCAMT](../../../source/tables/adempiere.m_costhistory.md) | `latest."newcamt"` |
| `NEWCOSTPRICE` | `decimal(38,10)` |  | not_null | [ADEMPIERE.M_COSTHISTORY.NEWCOSTPRICE](../../../source/tables/adempiere.m_costhistory.md) | `latest."newcostprice"` |
| `NEWCQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.M_COSTHISTORY.NEWCQTY](../../../source/tables/adempiere.m_costhistory.md) | `latest."newcqty"` |
| `NEWQTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.M_COSTHISTORY.NEWQTY](../../../source/tables/adempiere.m_costhistory.md) | `latest."newqty"` |
| `OLDCAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.M_COSTHISTORY.OLDCAMT](../../../source/tables/adempiere.m_costhistory.md) | `latest."oldcamt"` |
| `OLDCOSTPRICE` | `decimal(38,10)` |  | not_null | [ADEMPIERE.M_COSTHISTORY.OLDCOSTPRICE](../../../source/tables/adempiere.m_costhistory.md) | `latest."oldcostprice"` |
| `OLDCQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.M_COSTHISTORY.OLDCQTY](../../../source/tables/adempiere.m_costhistory.md) | `latest."oldcqty"` |
| `OLDQTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.M_COSTHISTORY.OLDQTY](../../../source/tables/adempiere.m_costhistory.md) | `latest."oldqty"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_COSTHISTORY.UPDATED](../../../source/tables/adempiere.m_costhistory.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_COSTHISTORY.UPDATEDBY](../../../source/tables/adempiere.m_costhistory.md) | `latest."updatedby"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_COSTHISTORY.M_PRODUCT_ID](../../../source/tables/adempiere.m_costhistory.md) | `latest."m_product_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_MCOSTHIS | — |
| `M_COSTDETAIL_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_COSTDETAIL_ID` | relationships → ADEMPIERE__M_COSTDETAIL."M_COSTDETAIL_ID" | foreign-key | foreign key MCOSTDETAIL_MCOSTHISTORY | — |
| `M_COSTELEMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_COSTELEMENT_ID` | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | foreign-key | foreign key MCOSTELEMENT_MCOSTHISTORY | — |
| `M_COSTHISTORY_ID` | unique | primary-key | the source's primary key | — |
| `M_COSTHISTORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_COSTHISTORY_UU` | not_null | not-null | the source column is NOT NULL | — |
| `M_COSTTYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_COSTTYPE_ID` | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID" | foreign-key | foreign key MCOSTTYPE_MCOSTHISTORY | — |
| `NEWCOSTPRICE` | not_null | not-null | the source column is NOT NULL | — |
| `NEWQTY` | not_null | not-null | the source column is NOT NULL | — |
| `OLDCOSTPRICE` | not_null | not-null | the source column is NOT NULL | — |
| `OLDQTY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MCOSTHISTORY | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_COSTHISTORY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_COSTHISTORY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_COSTHISTORY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_COSTDETAIL_ID",
    "M_COSTELEMENT_ID",
    "M_COSTHISTORY_ID",
    "M_COSTHISTORY_UU",
    "M_COSTTYPE_ID",
    "NEWCAMT",
    "NEWCOSTPRICE",
    "NEWCQTY",
    "NEWQTY",
    "OLDCAMT",
    "OLDCOSTPRICE",
    "OLDCQTY",
    "OLDQTY",
    "UPDATED",
    "UPDATEDBY",
    "M_PRODUCT_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
