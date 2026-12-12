---
title: "ADEMPIERE__CM_CONTAINERTTABLE"
order: 524
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.009b01
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__CM_CONTAINERTTABLE

The silver table `silver_ADEMPIERE.CM_CONTAINERTTABLE` holds the source table `ADEMPIERE.CM_CONTAINERTTABLE` cleaned and typed for use: 16 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_CONTAINERTTABLE](../../../source/data-model/cm/cm_containerttable.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_CONTAINERTTABLE` |
| Relation | `silver_ADEMPIERE.CM_CONTAINERTTABLE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_CONTAINERTTABLE.sql` |
| Materialized | table |
| Key | CM_CONTAINERTTABLE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `CM_CONTAINERTTABLE_ID` | `bigint` | unique, not_null | [ADEMPIERE.CM_CONTAINERTTABLE.CM_CONTAINERTTABLE_ID](../../../source/data-model/cm/cm_containerttable.md) | `latest."cm_containerttable_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.AD_CLIENT_ID](../../../source/data-model/cm/cm_containerttable.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.AD_ORG_ID](../../../source/data-model/cm/cm_containerttable.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.ISACTIVE](../../../source/data-model/cm/cm_containerttable.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.CREATED](../../../source/data-model/cm/cm_containerttable.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.CREATEDBY](../../../source/data-model/cm/cm_containerttable.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.UPDATED](../../../source/data-model/cm/cm_containerttable.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.UPDATEDBY](../../../source/data-model/cm/cm_containerttable.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.NAME](../../../source/data-model/cm/cm_containerttable.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.CM_CONTAINERTTABLE.DESCRIPTION](../../../source/data-model/cm/cm_containerttable.md) | `latest."description"` |
| `CM_CONTAINER_ID` | `bigint` | not_null, relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID" | [ADEMPIERE.CM_CONTAINERTTABLE.CM_CONTAINER_ID](../../../source/data-model/cm/cm_containerttable.md) | `latest."cm_container_id"` |
| `CM_TEMPLATETABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__CM_TEMPLATETABLE."CM_TEMPLATETABLE_ID" | [ADEMPIERE.CM_CONTAINERTTABLE.CM_TEMPLATETABLE_ID](../../../source/data-model/cm/cm_containerttable.md) | `latest."cm_templatetable_id"` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.CM_CONTAINERTTABLE.RECORD_ID](../../../source/data-model/cm/cm_containerttable.md) | `latest."record_id"` |
| `WHERECLAUSE` | `varchar` |  | [ADEMPIERE.CM_CONTAINERTTABLE.WHERECLAUSE](../../../source/data-model/cm/cm_containerttable.md) | `latest."whereclause"` |
| `OTHERCLAUSE` | `varchar` |  | [ADEMPIERE.CM_CONTAINERTTABLE.OTHERCLAUSE](../../../source/data-model/cm/cm_containerttable.md) | `latest."otherclause"` |
| `CM_CONTAINERTTABLE_UU` | `varchar` |  | [ADEMPIERE.CM_CONTAINERTTABLE.CM_CONTAINERTTABLE_UU](../../../source/data-model/cm/cm_containerttable.md) | `latest."cm_containerttable_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `CM_CONTAINERTTABLE_ID` | unique | primary-key | the source's primary key |
| `CM_CONTAINERTTABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `CM_CONTAINER_ID` | not_null | not-null | the source column is NOT NULL |
| `CM_CONTAINER_ID` | relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID" | foreign-key | foreign key CMCONTAINER_CMCONTAINERTTABLE |
| `CM_TEMPLATETABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `CM_TEMPLATETABLE_ID` | relationships → ADEMPIERE__CM_TEMPLATETABLE."CM_TEMPLATETABLE_ID" | foreign-key | foreign key CMTTABLE_CMCONTAINERTABLE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_CONTAINERTTABLE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_CONTAINERTTABLE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_CONTAINERTTABLE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_CONTAINERTTABLE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "CM_CONTAINER_ID",
    "CM_TEMPLATETABLE_ID",
    "RECORD_ID",
    "WHERECLAUSE",
    "OTHERCLAUSE",
    "CM_CONTAINERTTABLE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
