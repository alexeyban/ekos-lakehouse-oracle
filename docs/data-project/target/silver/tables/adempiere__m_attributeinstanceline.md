---
title: "ADEMPIERE__M_ATTRIBUTEINSTANCELINE"
order: 807
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.c80e44
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_ATTRIBUTEINSTANCELINE

The silver table `silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` holds the source table `ADEMPIERE.M_ATTRIBUTEINSTANCELINE` cleaned and typed for use: 12 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE](../../../source/data-model/m/m_attributeinstanceline.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` |
| Relation | `silver_ADEMPIERE.M_ATTRIBUTEINSTANCELINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_ATTRIBUTEINSTANCELINE.sql` |
| Materialized | table |
| Key | M_ATTRIBUTEINSTANCELINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.AD_CLIENT_ID](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.AD_ORG_ID](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.CREATED](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.CREATEDBY](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.ISACTIVE](../../../source/data-model/m/m_attributeinstanceline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LINE` | `bigint` | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.LINE](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."line"` |
| `M_ATTRIBUTEINSTANCELINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.M_ATTRIBUTEINSTANCELINE_ID](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."m_attributeinstanceline_id"` |
| `M_ATTRIBUTEINSTANCELINE_UU` | `varchar` | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.M_ATTRIBUTEINSTANCELINE_UU](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."m_attributeinstanceline_uu"` |
| `M_ATTRIBUTEINSTANCE_UU` | `varchar` | not_null, relationships → ADEMPIERE__M_ATTRIBUTEINSTANCE."M_ATTRIBUTEINSTANCE_UU" | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.M_ATTRIBUTEINSTANCE_UU](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."m_attributeinstance_uu"` |
| `M_ATTRIBUTEVALUE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTEVALUE."M_ATTRIBUTEVALUE_ID" | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.M_ATTRIBUTEVALUE_ID](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."m_attributevalue_id"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.UPDATED](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_ATTRIBUTEINSTANCELINE.UPDATEDBY](../../../source/data-model/m/m_attributeinstanceline.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_MATTRIBUTEINSTANCELIN |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_MATTRIBUTEINSTANCELINE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_MATTRIBUTEINSTANCELI |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTEINSTANCELINE_ID` | unique | primary-key | the source's primary key |
| `M_ATTRIBUTEINSTANCELINE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTEINSTANCELINE_UU` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTEINSTANCE_UU` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTEINSTANCE_UU` | relationships → ADEMPIERE__M_ATTRIBUTEINSTANCE."M_ATTRIBUTEINSTANCE_UU" | foreign-key | foreign key MATTRIBUTEINSTANCEUU_MATTRIBUT |
| `M_ATTRIBUTEVALUE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTEVALUE_ID` | relationships → ADEMPIERE__M_ATTRIBUTEVALUE."M_ATTRIBUTEVALUE_ID" | foreign-key | foreign key MATTRIBUTEVALUE_MATTRIBUTEINST |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_MATTRIBUTEINSTANCELI |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_ATTRIBUTEINSTANCELINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_ATTRIBUTEINSTANCELINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_ATTRIBUTEINSTANCELINE_ID"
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
    "LINE",
    "M_ATTRIBUTEINSTANCELINE_ID",
    "M_ATTRIBUTEINSTANCELINE_UU",
    "M_ATTRIBUTEINSTANCE_UU",
    "M_ATTRIBUTEVALUE_ID",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
