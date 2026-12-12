---
title: "ADEMPIERE__M_PRICELIST_VERSION"
order: 871
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.2c9d90
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_PRICELIST_VERSION

The silver table `silver_ADEMPIERE.M_PRICELIST_VERSION` holds the source table `ADEMPIERE.M_PRICELIST_VERSION` cleaned and typed for use: 16 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRICELIST_VERSION](../../../source/data-model/m/m_pricelist_version.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRICELIST_VERSION` |
| Relation | `silver_ADEMPIERE.M_PRICELIST_VERSION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRICELIST_VERSION.sql` |
| Materialized | table |
| Key | M_PRICELIST_VERSION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_PRICELIST_VERSION_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_PRICELIST_VERSION.M_PRICELIST_VERSION_ID](../../../source/data-model/m/m_pricelist_version.md) | `latest."m_pricelist_version_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_PRICELIST_VERSION.AD_CLIENT_ID](../../../source/data-model/m/m_pricelist_version.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_PRICELIST_VERSION.AD_ORG_ID](../../../source/data-model/m/m_pricelist_version.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_PRICELIST_VERSION.ISACTIVE](../../../source/data-model/m/m_pricelist_version.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRICELIST_VERSION.CREATED](../../../source/data-model/m/m_pricelist_version.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRICELIST_VERSION.CREATEDBY](../../../source/data-model/m/m_pricelist_version.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRICELIST_VERSION.UPDATED](../../../source/data-model/m/m_pricelist_version.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_PRICELIST_VERSION.UPDATEDBY](../../../source/data-model/m/m_pricelist_version.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_PRICELIST_VERSION.NAME](../../../source/data-model/m/m_pricelist_version.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_PRICELIST_VERSION.DESCRIPTION](../../../source/data-model/m/m_pricelist_version.md) | `latest."description"` |
| `M_PRICELIST_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.M_PRICELIST_VERSION.M_PRICELIST_ID](../../../source/data-model/m/m_pricelist_version.md) | `latest."m_pricelist_id"` |
| `M_DISCOUNTSCHEMA_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | [ADEMPIERE.M_PRICELIST_VERSION.M_DISCOUNTSCHEMA_ID](../../../source/data-model/m/m_pricelist_version.md) | `latest."m_discountschema_id"` |
| `VALIDFROM` | `timestamp(6)` | not_null | [ADEMPIERE.M_PRICELIST_VERSION.VALIDFROM](../../../source/data-model/m/m_pricelist_version.md) | `latest."validfrom"` |
| `PROCCREATE` | `varchar` |  | [ADEMPIERE.M_PRICELIST_VERSION.PROCCREATE](../../../source/data-model/m/m_pricelist_version.md) | `latest."proccreate"` |
| `M_PRICELIST_VERSION_BASE_ID` | `bigint` | relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID" | [ADEMPIERE.M_PRICELIST_VERSION.M_PRICELIST_VERSION_BASE_ID](../../../source/data-model/m/m_pricelist_version.md) | `latest."m_pricelist_version_base_id"` |
| `M_PRICELIST_VERSION_UU` | `varchar` |  | [ADEMPIERE.M_PRICELIST_VERSION.M_PRICELIST_VERSION_UU](../../../source/data-model/m/m_pricelist_version.md) | `latest."m_pricelist_version_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_PRICELIST_VERSION_ID` | unique | primary-key | the source's primary key |
| `M_PRICELIST_VERSION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_MPRICELISTVERSION |
| `M_DISCOUNTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `M_DISCOUNTSCHEMA_ID` | relationships → ADEMPIERE__M_DISCOUNTSCHEMA."M_DISCOUNTSCHEMA_ID" | foreign-key | foreign key MDISCOUNTS_MPLVERSION |
| `VALIDFROM` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_VERSION_BASE_ID` | relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID" | foreign-key | foreign key MPRICELISTVERSIONBASE_MPRICELI |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRICELIST_VERSION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRICELIST_VERSION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PRICELIST_VERSION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_PRICELIST_VERSION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "M_PRICELIST_ID",
    "M_DISCOUNTSCHEMA_ID",
    "VALIDFROM",
    "PROCCREATE",
    "M_PRICELIST_VERSION_BASE_ID",
    "M_PRICELIST_VERSION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
