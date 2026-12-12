---
title: "ADEMPIERE__M_PRODUCTIONPLAN"
order: 878
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.d804f4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_PRODUCTIONPLAN

The silver table `silver_ADEMPIERE.M_PRODUCTIONPLAN` holds the source table `ADEMPIERE.M_PRODUCTIONPLAN` cleaned and typed for use: 16 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRODUCTIONPLAN](../../../source/data-model/m/m_productionplan.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRODUCTIONPLAN` |
| Relation | `silver_ADEMPIERE.M_PRODUCTIONPLAN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRODUCTIONPLAN.sql` |
| Materialized | table |
| Key | M_PRODUCTIONPLAN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_PRODUCTIONPLAN_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_PRODUCTIONPLAN.M_PRODUCTIONPLAN_ID](../../../source/data-model/m/m_productionplan.md) | `latest."m_productionplan_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.AD_CLIENT_ID](../../../source/data-model/m/m_productionplan.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.AD_ORG_ID](../../../source/data-model/m/m_productionplan.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.ISACTIVE](../../../source/data-model/m/m_productionplan.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.CREATED](../../../source/data-model/m/m_productionplan.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.CREATEDBY](../../../source/data-model/m/m_productionplan.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.UPDATED](../../../source/data-model/m/m_productionplan.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.UPDATEDBY](../../../source/data-model/m/m_productionplan.md) | `latest."updatedby"` |
| `M_PRODUCTION_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID" | [ADEMPIERE.M_PRODUCTIONPLAN.M_PRODUCTION_ID](../../../source/data-model/m/m_productionplan.md) | `latest."m_production_id"` |
| `LINE` | `bigint` | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.LINE](../../../source/data-model/m/m_productionplan.md) | `latest."line"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.M_PRODUCTIONPLAN.M_PRODUCT_ID](../../../source/data-model/m/m_productionplan.md) | `latest."m_product_id"` |
| `PRODUCTIONQTY` | `decimal(38,10)` | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.PRODUCTIONQTY](../../../source/data-model/m/m_productionplan.md) | `latest."productionqty"` |
| `M_LOCATOR_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.M_PRODUCTIONPLAN.M_LOCATOR_ID](../../../source/data-model/m/m_productionplan.md) | `latest."m_locator_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_PRODUCTIONPLAN.DESCRIPTION](../../../source/data-model/m/m_productionplan.md) | `latest."description"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_PRODUCTIONPLAN.PROCESSED](../../../source/data-model/m/m_productionplan.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCTIONPLAN_UU` | `varchar` |  | [ADEMPIERE.M_PRODUCTIONPLAN.M_PRODUCTIONPLAN_UU](../../../source/data-model/m/m_productionplan.md) | `latest."m_productionplan_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_PRODUCTIONPLAN_ID` | unique | primary-key | the source's primary key |
| `M_PRODUCTIONPLAN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCTION_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCTION_ID` | relationships → ADEMPIERE__M_PRODUCTION."M_PRODUCTION_ID" | foreign-key | foreign key MPRODUCTION_PLAN |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_MPRODUCTIONPLAN |
| `PRODUCTIONQTY` | not_null | not-null | the source column is NOT NULL |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_MPRODUCTIONPLAN |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |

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
