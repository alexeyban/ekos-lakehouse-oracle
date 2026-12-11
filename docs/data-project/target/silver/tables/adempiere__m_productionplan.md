---
title: "ADEMPIERE__M_PRODUCTIONPLAN"
order: 878
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.c8480c
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_PRODUCTIONPLAN

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRODUCTIONPLAN](../../../source/tables/adempiere.m_productionplan.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRODUCTIONPLAN` |
| Relation | `silver_ADEMPIERE.M_PRODUCTIONPLAN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRODUCTIONPLAN.sql` |
| Materialized | table |
| Key | M_PRODUCTIONPLAN_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_PRODUCTIONPLAN_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_PRODUCTIONPLAN.M_PRODUCTIONPLAN_ID](../../../source/tables/adempiere.m_productionplan.md) | `latest."m_productionplan_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.AD_CLIENT_ID](../../../source/tables/adempiere.m_productionplan.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.AD_ORG_ID](../../../source/tables/adempiere.m_productionplan.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.ISACTIVE](../../../source/tables/adempiere.m_productionplan.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.CREATED](../../../source/tables/adempiere.m_productionplan.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.CREATEDBY](../../../source/tables/adempiere.m_productionplan.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.UPDATED](../../../source/tables/adempiere.m_productionplan.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.UPDATEDBY](../../../source/tables/adempiere.m_productionplan.md) | `latest."updatedby"` |
| `M_PRODUCTION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID" | [ADEMPIERE.M_PRODUCTIONPLAN.M_PRODUCTION_ID](../../../source/tables/adempiere.m_productionplan.md) | `latest."m_production_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.LINE](../../../source/tables/adempiere.m_productionplan.md) | `latest."line"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_PRODUCTIONPLAN.M_PRODUCT_ID](../../../source/tables/adempiere.m_productionplan.md) | `latest."m_product_id"` |
| `PRODUCTIONQTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.PRODUCTIONQTY](../../../source/tables/adempiere.m_productionplan.md) | `latest."productionqty"` |
| `M_LOCATOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_PRODUCTIONPLAN.M_LOCATOR_ID](../../../source/tables/adempiere.m_productionplan.md) | `latest."m_locator_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_PRODUCTIONPLAN.DESCRIPTION](../../../source/tables/adempiere.m_productionplan.md) | `latest."description"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.PROCESSED](../../../source/tables/adempiere.m_productionplan.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCTIONPLAN_UU` | `varchar` |  |  | [ADEMPIERE.M_PRODUCTIONPLAN.M_PRODUCTIONPLAN_UU](../../../source/tables/adempiere.m_productionplan.md) | `latest."m_productionplan_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_PRODUCTIONPLAN_ID` | unique | primary-key | the source's primary key | — |
| `M_PRODUCTIONPLAN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCTION_ID` | relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID" | foreign-key | foreign key MPRODUCTION_PLAN | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MPRODUCTIONPLAN | — |
| `PRODUCTIONQTY` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MPRODUCTIONPLAN | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRODUCTIONPLAN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRODUCTIONPLAN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PRODUCTIONPLAN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_PRODUCTIONPLAN_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_PRODUCTION_ID",
    "LINE",
    "M_PRODUCT_ID",
    "PRODUCTIONQTY",
    "M_LOCATOR_ID",
    "DESCRIPTION",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "M_PRODUCTIONPLAN_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
