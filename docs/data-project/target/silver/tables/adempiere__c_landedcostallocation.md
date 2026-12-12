---
title: "ADEMPIERE__C_LANDEDCOSTALLOCATION"
order: 647
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.8fa3f6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_LANDEDCOSTALLOCATION

The silver table `silver_ADEMPIERE.C_LANDEDCOSTALLOCATION` holds the source table `ADEMPIERE.C_LANDEDCOSTALLOCATION` cleaned and typed for use: 16 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_LANDEDCOSTALLOCATION](../../../source/data-model/c/c_landedcostallocation.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_LANDEDCOSTALLOCATION` |
| Relation | `silver_ADEMPIERE.C_LANDEDCOSTALLOCATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_LANDEDCOSTALLOCATION.sql` |
| Materialized | table |
| Key | C_LANDEDCOSTALLOCATION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_LANDEDCOSTALLOCATION_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_LANDEDCOSTALLOCATION.C_LANDEDCOSTALLOCATION_ID](../../../source/data-model/c/c_landedcostallocation.md) | `latest."c_landedcostallocation_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_LANDEDCOSTALLOCATION.AD_CLIENT_ID](../../../source/data-model/c/c_landedcostallocation.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_LANDEDCOSTALLOCATION.AD_ORG_ID](../../../source/data-model/c/c_landedcostallocation.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_LANDEDCOSTALLOCATION.CREATED](../../../source/data-model/c/c_landedcostallocation.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_LANDEDCOSTALLOCATION.CREATEDBY](../../../source/data-model/c/c_landedcostallocation.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_LANDEDCOSTALLOCATION.UPDATED](../../../source/data-model/c/c_landedcostallocation.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_LANDEDCOSTALLOCATION.UPDATEDBY](../../../source/data-model/c/c_landedcostallocation.md) | `latest."updatedby"` |
| `C_INVOICELINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.C_LANDEDCOSTALLOCATION.C_INVOICELINE_ID](../../../source/data-model/c/c_landedcostallocation.md) | `latest."c_invoiceline_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_LANDEDCOSTALLOCATION.M_PRODUCT_ID](../../../source/data-model/c/c_landedcostallocation.md) | `latest."m_product_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.C_LANDEDCOSTALLOCATION.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/c/c_landedcostallocation.md) | `latest."m_attributesetinstance_id"` |
| `M_COSTELEMENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | [ADEMPIERE.C_LANDEDCOSTALLOCATION.M_COSTELEMENT_ID](../../../source/data-model/c/c_landedcostallocation.md) | `latest."m_costelement_id"` |
| `AMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_LANDEDCOSTALLOCATION.AMT](../../../source/data-model/c/c_landedcostallocation.md) | `latest."amt"` |
| `QTY` | `decimal(38,10)` | not_null | [ADEMPIERE.C_LANDEDCOSTALLOCATION.QTY](../../../source/data-model/c/c_landedcostallocation.md) | `latest."qty"` |
| `BASE` | `decimal(38,10)` | not_null | [ADEMPIERE.C_LANDEDCOSTALLOCATION.BASE](../../../source/data-model/c/c_landedcostallocation.md) | `latest."base"` |
| `C_LANDEDCOSTALLOCATION_UU` | `varchar` |  | [ADEMPIERE.C_LANDEDCOSTALLOCATION.C_LANDEDCOSTALLOCATION_UU](../../../source/data-model/c/c_landedcostallocation.md) | `latest."c_landedcostallocation_uu"` |
| `M_INOUTLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.C_LANDEDCOSTALLOCATION.M_INOUTLINE_ID](../../../source/data-model/c/c_landedcostallocation.md) | `latest."m_inoutline_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_LANDEDCOSTALLOCATION_ID` | unique | primary-key | the source's primary key |
| `C_LANDEDCOSTALLOCATION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICELINE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_CLANDEDCOSTALLOC |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CLANDEDCOSTALLOC |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MASI_CLANDEDCOSTALLOCATION |
| `M_COSTELEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_COSTELEMENT_ID` | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | foreign-key | foreign key MCOSTELEMENT_MLANDEDCOSTALLOC |
| `AMT` | not_null | not-null | the source column is NOT NULL |
| `QTY` | not_null | not-null | the source column is NOT NULL |
| `BASE` | not_null | not-null | the source column is NOT NULL |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_CLANDEDCOSTALLOCATI |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_LANDEDCOSTALLOCATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_LANDEDCOSTALLOCATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_LANDEDCOSTALLOCATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_LANDEDCOSTALLOCATION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_INVOICELINE_ID",
    "M_PRODUCT_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_COSTELEMENT_ID",
    "AMT",
    "QTY",
    "BASE",
    "C_LANDEDCOSTALLOCATION_UU",
    "M_INOUTLINE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
