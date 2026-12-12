---
title: "ADEMPIERE__S_RESOURCEASSIGNMENT"
order: 1013
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.0bb8fd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__S_RESOURCEASSIGNMENT

The silver table `silver_ADEMPIERE.S_RESOURCEASSIGNMENT` holds the source table `ADEMPIERE.S_RESOURCEASSIGNMENT` cleaned and typed for use: 16 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.S_RESOURCEASSIGNMENT](../../../source/data-model/s/s_resourceassignment.md) |
| Bronze | `bronze_idem_ADEMPIERE.S_RESOURCEASSIGNMENT` |
| Relation | `silver_ADEMPIERE.S_RESOURCEASSIGNMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__S_RESOURCEASSIGNMENT.sql` |
| Materialized | table |
| Key | S_RESOURCEASSIGNMENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `S_RESOURCEASSIGNMENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.S_RESOURCEASSIGNMENT_ID](../../../source/data-model/s/s_resourceassignment.md) | `latest."s_resourceassignment_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.AD_CLIENT_ID](../../../source/data-model/s/s_resourceassignment.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.AD_ORG_ID](../../../source/data-model/s/s_resourceassignment.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.ISACTIVE](../../../source/data-model/s/s_resourceassignment.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.CREATED](../../../source/data-model/s/s_resourceassignment.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.CREATEDBY](../../../source/data-model/s/s_resourceassignment.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.UPDATED](../../../source/data-model/s/s_resourceassignment.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.UPDATEDBY](../../../source/data-model/s/s_resourceassignment.md) | `latest."updatedby"` |
| `S_RESOURCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | [ADEMPIERE.S_RESOURCEASSIGNMENT.S_RESOURCE_ID](../../../source/data-model/s/s_resourceassignment.md) | `latest."s_resource_id"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.NAME](../../../source/data-model/s/s_resourceassignment.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.S_RESOURCEASSIGNMENT.DESCRIPTION](../../../source/data-model/s/s_resourceassignment.md) | `latest."description"` |
| `ASSIGNDATEFROM` | `timestamp(6)` | not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.ASSIGNDATEFROM](../../../source/data-model/s/s_resourceassignment.md) | `latest."assigndatefrom"` |
| `ASSIGNDATETO` | `timestamp(6)` |  | [ADEMPIERE.S_RESOURCEASSIGNMENT.ASSIGNDATETO](../../../source/data-model/s/s_resourceassignment.md) | `latest."assigndateto"` |
| `QTY` | `decimal(38,0)` |  | [ADEMPIERE.S_RESOURCEASSIGNMENT.QTY](../../../source/data-model/s/s_resourceassignment.md) | `latest."qty"` |
| `ISCONFIRMED` | `boolean` | not_null | [ADEMPIERE.S_RESOURCEASSIGNMENT.ISCONFIRMED](../../../source/data-model/s/s_resourceassignment.md) | `CASE latest."isconfirmed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `S_RESOURCEASSIGNMENT_UU` | `varchar` |  | [ADEMPIERE.S_RESOURCEASSIGNMENT.S_RESOURCEASSIGNMENT_UU](../../../source/data-model/s/s_resourceassignment.md) | `latest."s_resourceassignment_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `S_RESOURCEASSIGNMENT_ID` | unique | primary-key | the source's primary key |
| `S_RESOURCEASSIGNMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `S_RESOURCE_ID` | not_null | not-null | the source column is NOT NULL |
| `S_RESOURCE_ID` | relationships → ADEMPIERE__S_RESOURCE."S_RESOURCE_ID" | foreign-key | foreign key SRESOURCE_SRESOURCEASSIGNMENT |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ASSIGNDATEFROM` | not_null | not-null | the source column is NOT NULL |
| `ISCONFIRMED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='S_RESOURCEASSIGNMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'S_RESOURCEASSIGNMENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "S_RESOURCEASSIGNMENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "S_RESOURCEASSIGNMENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "S_RESOURCE_ID",
    "NAME",
    "DESCRIPTION",
    "ASSIGNDATEFROM",
    "ASSIGNDATETO",
    "QTY",
    case "ISCONFIRMED" when 'Y' then true when 'N' then false end as "ISCONFIRMED",
    "S_RESOURCEASSIGNMENT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
