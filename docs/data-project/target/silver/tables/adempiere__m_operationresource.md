---
title: "ADEMPIERE__M_OPERATIONRESOURCE"
order: 863
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.bb797d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_OPERATIONRESOURCE

The silver table `silver_ADEMPIERE.M_OPERATIONRESOURCE` holds the source table `ADEMPIERE.M_OPERATIONRESOURCE` cleaned and typed for use: 18 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_OPERATIONRESOURCE](../../../source/data-model/m/m_operationresource.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_OPERATIONRESOURCE` |
| Relation | `silver_ADEMPIERE.M_OPERATIONRESOURCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_OPERATIONRESOURCE.sql` |
| Materialized | table |
| Key | M_OPERATIONRESOURCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_OPERATIONRESOURCE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_OPERATIONRESOURCE.M_OPERATIONRESOURCE_ID](../../../source/data-model/m/m_operationresource.md) | `latest."m_operationresource_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.AD_CLIENT_ID](../../../source/data-model/m/m_operationresource.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.AD_ORG_ID](../../../source/data-model/m/m_operationresource.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.ISACTIVE](../../../source/data-model/m/m_operationresource.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.CREATED](../../../source/data-model/m/m_operationresource.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.CREATEDBY](../../../source/data-model/m/m_operationresource.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.UPDATED](../../../source/data-model/m/m_operationresource.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.UPDATEDBY](../../../source/data-model/m/m_operationresource.md) | `latest."updatedby"` |
| `M_PRODUCTOPERATION_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCTOPERATION."M_PRODUCTOPERATION_ID" | [ADEMPIERE.M_OPERATIONRESOURCE.M_PRODUCTOPERATION_ID](../../../source/data-model/m/m_operationresource.md) | `latest."m_productoperation_id"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.NAME](../../../source/data-model/m/m_operationresource.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_OPERATIONRESOURCE.DESCRIPTION](../../../source/data-model/m/m_operationresource.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.M_OPERATIONRESOURCE.HELP](../../../source/data-model/m/m_operationresource.md) | `latest."help"` |
| `A_ASSET_ID` | `bigint` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.M_OPERATIONRESOURCE.A_ASSET_ID](../../../source/data-model/m/m_operationresource.md) | `latest."a_asset_id"` |
| `C_JOB_ID` | `bigint` | relationships → ADEMPIERE__C_JOB."C_JOB_ID" | [ADEMPIERE.M_OPERATIONRESOURCE.C_JOB_ID](../../../source/data-model/m/m_operationresource.md) | `latest."c_job_id"` |
| `SETUPTIME` | `decimal(38,10)` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.SETUPTIME](../../../source/data-model/m/m_operationresource.md) | `latest."setuptime"` |
| `UNITRUNTIME` | `decimal(38,10)` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.UNITRUNTIME](../../../source/data-model/m/m_operationresource.md) | `latest."unitruntime"` |
| `TEARDOWNTIME` | `decimal(38,10)` | not_null | [ADEMPIERE.M_OPERATIONRESOURCE.TEARDOWNTIME](../../../source/data-model/m/m_operationresource.md) | `latest."teardowntime"` |
| `M_OPERATIONRESOURCE_UU` | `varchar` |  | [ADEMPIERE.M_OPERATIONRESOURCE.M_OPERATIONRESOURCE_UU](../../../source/data-model/m/m_operationresource.md) | `latest."m_operationresource_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_OPERATIONRESOURCE_ID` | unique | primary-key | the source's primary key |
| `M_OPERATIONRESOURCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCTOPERATION_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCTOPERATION_ID` | relationships → ADEMPIERE__M_PRODUCTOPERATION."M_PRODUCTOPERATION_ID" | foreign-key | foreign key MPRODUCTOP_MOPRESOURCE |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_MOPERATIONRESOURCE |
| `C_JOB_ID` | relationships → ADEMPIERE__C_JOB."C_JOB_ID" | foreign-key | foreign key CJOB_MOPERATIONRESOURCE |
| `SETUPTIME` | not_null | not-null | the source column is NOT NULL |
| `UNITRUNTIME` | not_null | not-null | the source column is NOT NULL |
| `TEARDOWNTIME` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_OPERATIONRESOURCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_OPERATIONRESOURCE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_OPERATIONRESOURCE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_OPERATIONRESOURCE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_PRODUCTOPERATION_ID",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "A_ASSET_ID",
    "C_JOB_ID",
    "SETUPTIME",
    "UNITRUNTIME",
    "TEARDOWNTIME",
    "M_OPERATIONRESOURCE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
