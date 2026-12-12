---
title: "ADEMPIERE__M_COST"
order: 821
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.128bee
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_COST

The silver table `silver_ADEMPIERE.M_COST` holds the source table `ADEMPIERE.M_COST` cleaned and typed for use: 23 column(s) checked by 22 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_COST](../../../source/data-model/m/m_cost.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_COST` |
| Relation | `silver_ADEMPIERE.M_COST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_COST.sql` |
| Materialized | table |
| Key | AD_CLIENT_ID, AD_ORG_ID, M_PRODUCT_ID, M_COSTTYPE_ID, C_ACCTSCHEMA_ID, M_COSTELEMENT_ID, M_ATTRIBUTESETINSTANCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.M_COST.AD_CLIENT_ID](../../../source/data-model/m/m_cost.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_COST.AD_ORG_ID](../../../source/data-model/m/m_cost.md) | `latest."ad_org_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_COST.M_PRODUCT_ID](../../../source/data-model/m/m_cost.md) | `latest."m_product_id"` |
| `M_COSTTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID" | [ADEMPIERE.M_COST.M_COSTTYPE_ID](../../../source/data-model/m/m_cost.md) | `latest."m_costtype_id"` |
| `C_ACCTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.M_COST.C_ACCTSCHEMA_ID](../../../source/data-model/m/m_cost.md) | `latest."c_acctschema_id"` |
| `M_COSTELEMENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | [ADEMPIERE.M_COST.M_COSTELEMENT_ID](../../../source/data-model/m/m_cost.md) | `latest."m_costelement_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_COST.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/m/m_cost.md) | `latest."m_attributesetinstance_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_COST.ISACTIVE](../../../source/data-model/m/m_cost.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_COST.CREATED](../../../source/data-model/m/m_cost.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_COST.CREATEDBY](../../../source/data-model/m/m_cost.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_COST.UPDATED](../../../source/data-model/m/m_cost.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_COST.UPDATEDBY](../../../source/data-model/m/m_cost.md) | `latest."updatedby"` |
| `CURRENTCOSTPRICE` | `decimal(38,0)` | not_null | [ADEMPIERE.M_COST.CURRENTCOSTPRICE](../../../source/data-model/m/m_cost.md) | `latest."currentcostprice"` |
| `CURRENTQTY` | `decimal(38,0)` | not_null | [ADEMPIERE.M_COST.CURRENTQTY](../../../source/data-model/m/m_cost.md) | `latest."currentqty"` |
| `CUMULATEDAMT` | `decimal(38,0)` |  | [ADEMPIERE.M_COST.CUMULATEDAMT](../../../source/data-model/m/m_cost.md) | `latest."cumulatedamt"` |
| `CUMULATEDQTY` | `decimal(38,0)` |  | [ADEMPIERE.M_COST.CUMULATEDQTY](../../../source/data-model/m/m_cost.md) | `latest."cumulatedqty"` |
| `FUTURECOSTPRICE` | `decimal(38,0)` |  | [ADEMPIERE.M_COST.FUTURECOSTPRICE](../../../source/data-model/m/m_cost.md) | `latest."futurecostprice"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_COST.DESCRIPTION](../../../source/data-model/m/m_cost.md) | `latest."description"` |
| `PERCENT` | `bigint` |  | [ADEMPIERE.M_COST.PERCENT](../../../source/data-model/m/m_cost.md) | `latest."percent"` |
| `CURRENTCOSTPRICELL` | `decimal(38,2)` |  | [ADEMPIERE.M_COST.CURRENTCOSTPRICELL](../../../source/data-model/m/m_cost.md) | `latest."currentcostpricell"` |
| `FUTURECOSTPRICELL` | `decimal(38,10)` |  | [ADEMPIERE.M_COST.FUTURECOSTPRICELL](../../../source/data-model/m/m_cost.md) | `latest."futurecostpricell"` |
| `ISCOSTFROZEN` | `boolean` |  | [ADEMPIERE.M_COST.ISCOSTFROZEN](../../../source/data-model/m/m_cost.md) | `CASE latest."iscostfrozen" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_COST_UU` | `varchar` |  | [ADEMPIERE.M_COST.M_COST_UU](../../../source/data-model/m/m_cost.md) | `latest."m_cost_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (AD_CLIENT_ID, AD_ORG_ID, M_PRODUCT_ID, M_COSTTYPE_ID, C_ACCTSCHEMA_ID, M_COSTELEMENT_ID, M_ATTRIBUTESETINSTANCE_ID) | primary-key | the source's primary key |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_MCOST |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_M_COST |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MCOST |
| `M_COSTTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_COSTTYPE_ID` | relationships → ADEMPIERE__M_COSTTYPE."M_COSTTYPE_ID" | foreign-key | foreign key MCOSTTYPE_MCOST |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_MCOST |
| `M_COSTELEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_COSTELEMENT_ID` | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | foreign-key | foreign key MCOSTELEMENT_MCOST |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MASI_MCOST |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CURRENTCOSTPRICE` | not_null | not-null | the source column is NOT NULL |
| `CURRENTQTY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_COST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_COST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_CLIENT_ID", "AD_ORG_ID", "M_PRODUCT_ID", "M_COSTTYPE_ID", "C_ACCTSCHEMA_ID", "M_COSTELEMENT_ID", "M_ATTRIBUTESETINSTANCE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "M_PRODUCT_ID",
    "M_COSTTYPE_ID",
    "C_ACCTSCHEMA_ID",
    "M_COSTELEMENT_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "CURRENTCOSTPRICE",
    "CURRENTQTY",
    "CUMULATEDAMT",
    "CUMULATEDQTY",
    "FUTURECOSTPRICE",
    "DESCRIPTION",
    "PERCENT",
    "CURRENTCOSTPRICELL",
    "FUTURECOSTPRICELL",
    case "ISCOSTFROZEN" when 'Y' then true when 'N' then false end as "ISCOSTFROZEN",
    "M_COST_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
