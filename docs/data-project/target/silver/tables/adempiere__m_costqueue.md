---
title: "ADEMPIERE__M_COSTQUEUE"
order: 825
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0460b6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_COSTQUEUE

The silver table `silver_ADEMPIERE.M_COSTQUEUE` holds the source table `ADEMPIERE.M_COSTQUEUE` cleaned and typed for use: 16 column(s) checked by 21 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_COSTQUEUE](../../../source/data-model/m/m_costqueue.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_COSTQUEUE` |
| Relation | `silver_ADEMPIERE.M_COSTQUEUE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_COSTQUEUE.sql` |
| Materialized | table |
| Key | M_COSTQUEUE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_COSTQUEUE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_COSTQUEUE.M_COSTQUEUE_ID](../../../source/data-model/m/m_costqueue.md) | `latest."m_costqueue_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_COSTQUEUE.AD_CLIENT_ID](../../../source/data-model/m/m_costqueue.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_COSTQUEUE.AD_ORG_ID](../../../source/data-model/m/m_costqueue.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_COSTQUEUE.ISACTIVE](../../../source/data-model/m/m_costqueue.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_COSTQUEUE.CREATED](../../../source/data-model/m/m_costqueue.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_COSTQUEUE.CREATEDBY](../../../source/data-model/m/m_costqueue.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_COSTQUEUE.UPDATED](../../../source/data-model/m/m_costqueue.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_COSTQUEUE.UPDATEDBY](../../../source/data-model/m/m_costqueue.md) | `latest."updatedby"` |
| `M_COSTTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID" | [ADEMPIERE.M_COSTQUEUE.M_COSTTYPE_ID](../../../source/data-model/m/m_costqueue.md) | `latest."m_costtype_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.M_COSTQUEUE.C_ACCTSCHEMA_ID](../../../source/data-model/m/m_costqueue.md) | `latest."c_acctschema_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_COSTQUEUE.M_PRODUCT_ID](../../../source/data-model/m/m_costqueue.md) | `latest."m_product_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_COSTQUEUE.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/m/m_costqueue.md) | `latest."m_attributesetinstance_id"` |
| `M_COSTELEMENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | [ADEMPIERE.M_COSTQUEUE.M_COSTELEMENT_ID](../../../source/data-model/m/m_costqueue.md) | `latest."m_costelement_id"` |
| `CURRENTCOSTPRICE` | `decimal(38,10)` | not_null | [ADEMPIERE.M_COSTQUEUE.CURRENTCOSTPRICE](../../../source/data-model/m/m_costqueue.md) | `latest."currentcostprice"` |
| `CURRENTQTY` | `decimal(38,10)` | not_null | [ADEMPIERE.M_COSTQUEUE.CURRENTQTY](../../../source/data-model/m/m_costqueue.md) | `latest."currentqty"` |
| `M_COSTQUEUE_UU` | `varchar` |  | [ADEMPIERE.M_COSTQUEUE.M_COSTQUEUE_UU](../../../source/data-model/m/m_costqueue.md) | `latest."m_costqueue_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_COSTQUEUE_ID` | unique | primary-key | the source's primary key |
| `M_COSTQUEUE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_COSTTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_COSTTYPE_ID` | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID" | foreign-key | foreign key MCOSTTYPE_MCOSTQUEUE |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_MCOSTQUEUE |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MCOSTQUEUE |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MASI_MCOSTQUEUE |
| `M_COSTELEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_COSTELEMENT_ID` | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | foreign-key | foreign key MCOSTELEMENT_MCOSTQUEUE |
| `CURRENTCOSTPRICE` | not_null | not-null | the source column is NOT NULL |
| `CURRENTQTY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_COSTQUEUE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_COSTQUEUE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_COSTQUEUE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_COSTQUEUE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_COSTTYPE_ID",
    "C_ACCTSCHEMA_ID",
    "M_PRODUCT_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_COSTELEMENT_ID",
    "CURRENTCOSTPRICE",
    "CURRENTQTY",
    "M_COSTQUEUE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
