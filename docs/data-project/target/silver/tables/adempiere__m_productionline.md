---
title: "ADEMPIERE__M_PRODUCTIONLINE"
order: 876
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.80b3b1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_PRODUCTIONLINE

The actual quantities (BOM = planned)

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRODUCTIONLINE](../../../source/tables/adempiere.m_productionline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRODUCTIONLINE` |
| Relation | `silver_ADEMPIERE.M_PRODUCTIONLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRODUCTIONLINE.sql` |
| Materialized | table |
| Key | M_PRODUCTIONLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_PRODUCTIONLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_PRODUCTIONLINE.M_PRODUCTIONLINE_ID](../../../source/tables/adempiere.m_productionline.md) | `latest."m_productionline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCTIONLINE.AD_CLIENT_ID](../../../source/tables/adempiere.m_productionline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCTIONLINE.AD_ORG_ID](../../../source/tables/adempiere.m_productionline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCTIONLINE.ISACTIVE](../../../source/tables/adempiere.m_productionline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRODUCTIONLINE.CREATED](../../../source/tables/adempiere.m_productionline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCTIONLINE.CREATEDBY](../../../source/tables/adempiere.m_productionline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRODUCTIONLINE.UPDATED](../../../source/tables/adempiere.m_productionline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCTIONLINE.UPDATEDBY](../../../source/tables/adempiere.m_productionline.md) | `latest."updatedby"` |
| `M_PRODUCTIONPLAN_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCTIONPLAN."M_PRODUCTIONPLAN_ID" | [ADEMPIERE.M_PRODUCTIONLINE.M_PRODUCTIONPLAN_ID](../../../source/tables/adempiere.m_productionline.md) | `latest."m_productionplan_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCTIONLINE.LINE](../../../source/tables/adempiere.m_productionline.md) | `latest."line"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_PRODUCTIONLINE.M_PRODUCT_ID](../../../source/tables/adempiere.m_productionline.md) | `latest."m_product_id"` |
| `MOVEMENTQTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.M_PRODUCTIONLINE.MOVEMENTQTY](../../../source/tables/adempiere.m_productionline.md) | `latest."movementqty"` |
| `M_LOCATOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_PRODUCTIONLINE.M_LOCATOR_ID](../../../source/tables/adempiere.m_productionline.md) | `latest."m_locator_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_PRODUCTIONLINE.DESCRIPTION](../../../source/tables/adempiere.m_productionline.md) | `latest."description"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_PRODUCTIONLINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_productionline.md) | `latest."m_attributesetinstance_id"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCTIONLINE.PROCESSED](../../../source/tables/adempiere.m_productionline.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCTIONLINE_UU` | `varchar` |  |  | [ADEMPIERE.M_PRODUCTIONLINE.M_PRODUCTIONLINE_UU](../../../source/tables/adempiere.m_productionline.md) | `latest."m_productionline_uu"` |
| `M_PRODUCTION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID" | [ADEMPIERE.M_PRODUCTIONLINE.M_PRODUCTION_ID](../../../source/tables/adempiere.m_productionline.md) | `latest."m_production_id"` |
| `PLANNEDQTY` | `decimal(38,10)` |  |  | [ADEMPIERE.M_PRODUCTIONLINE.PLANNEDQTY](../../../source/tables/adempiere.m_productionline.md) | `latest."plannedqty"` |
| `QTYUSED` | `decimal(38,10)` |  |  | [ADEMPIERE.M_PRODUCTIONLINE.QTYUSED](../../../source/tables/adempiere.m_productionline.md) | `latest."qtyused"` |
| `ISENDPRODUCT` | `boolean` |  |  | [ADEMPIERE.M_PRODUCTIONLINE.ISENDPRODUCT](../../../source/tables/adempiere.m_productionline.md) | `CASE latest."isendproduct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_PRODUCTIONLINE_ID` | unique | primary-key | the source's primary key | — |
| `M_PRODUCTIONLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCTIONPLAN_ID` | relationships → ADEMPIERE__M_PRODUCTIONPLAN."M_PRODUCTIONPLAN_ID" | foreign-key | foreign key MPRODUCTIONPLAN_LINE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MPRODUCTIONLINE | — |
| `MOVEMENTQTY` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MPRODUCTIONLINE | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST_MPRODUCTIONLINE | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCTION_ID` | relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID" | foreign-key | foreign key MPRODUCTION_MPRODUCTIONLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRODUCTIONLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRODUCTIONLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PRODUCTIONLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_PRODUCTIONLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_PRODUCTIONPLAN_ID",
    "LINE",
    "M_PRODUCT_ID",
    "MOVEMENTQTY",
    "M_LOCATOR_ID",
    "DESCRIPTION",
    "M_ATTRIBUTESETINSTANCE_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "M_PRODUCTIONLINE_UU",
    "M_PRODUCTION_ID",
    "PLANNEDQTY",
    "QTYUSED",
    case "ISENDPRODUCT" when 'Y' then true when 'N' then false end as "ISENDPRODUCT",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
