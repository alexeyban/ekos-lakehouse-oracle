---
title: "ADEMPIERE__CM_CONTAINERTTABLE"
order: 524
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.3f406a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__CM_CONTAINERTTABLE

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_CONTAINERTTABLE](../../../source/tables/adempiere.cm_containerttable.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_CONTAINERTTABLE` |
| Relation | `silver_ADEMPIERE.CM_CONTAINERTTABLE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_CONTAINERTTABLE.sql` |
| Materialized | table |
| Key | CM_CONTAINERTTABLE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `CM_CONTAINERTTABLE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.CM_CONTAINERTTABLE.CM_CONTAINERTTABLE_ID](../../../source/tables/adempiere.cm_containerttable.md) | `latest."cm_containerttable_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.AD_CLIENT_ID](../../../source/tables/adempiere.cm_containerttable.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.AD_ORG_ID](../../../source/tables/adempiere.cm_containerttable.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.ISACTIVE](../../../source/tables/adempiere.cm_containerttable.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.CREATED](../../../source/tables/adempiere.cm_containerttable.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.CREATEDBY](../../../source/tables/adempiere.cm_containerttable.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.UPDATED](../../../source/tables/adempiere.cm_containerttable.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.UPDATEDBY](../../../source/tables/adempiere.cm_containerttable.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.CM_CONTAINERTTABLE.NAME](../../../source/tables/adempiere.cm_containerttable.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINERTTABLE.DESCRIPTION](../../../source/tables/adempiere.cm_containerttable.md) | `latest."description"` |
| `CM_CONTAINER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID" | [ADEMPIERE.CM_CONTAINERTTABLE.CM_CONTAINER_ID](../../../source/tables/adempiere.cm_containerttable.md) | `latest."cm_container_id"` |
| `CM_TEMPLATETABLE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__CM_TEMPLATETABLE."CM_TEMPLATETABLE_ID" | [ADEMPIERE.CM_CONTAINERTTABLE.CM_TEMPLATETABLE_ID](../../../source/tables/adempiere.cm_containerttable.md) | `latest."cm_templatetable_id"` |
| `RECORD_ID` | `bigint` |  |  | [ADEMPIERE.CM_CONTAINERTTABLE.RECORD_ID](../../../source/tables/adempiere.cm_containerttable.md) | `latest."record_id"` |
| `WHERECLAUSE` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINERTTABLE.WHERECLAUSE](../../../source/tables/adempiere.cm_containerttable.md) | `latest."whereclause"` |
| `OTHERCLAUSE` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINERTTABLE.OTHERCLAUSE](../../../source/tables/adempiere.cm_containerttable.md) | `latest."otherclause"` |
| `CM_CONTAINERTTABLE_UU` | `varchar` |  |  | [ADEMPIERE.CM_CONTAINERTTABLE.CM_CONTAINERTTABLE_UU](../../../source/tables/adempiere.cm_containerttable.md) | `latest."cm_containerttable_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `CM_CONTAINERTTABLE_ID` | unique | primary-key | the source's primary key | — |
| `CM_CONTAINERTTABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `CM_CONTAINER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CM_CONTAINER_ID` | relationships → ADEMPIERE__CM_CONTAINER."CM_CONTAINER_ID" | foreign-key | foreign key CMCONTAINER_CMCONTAINERTTABLE | — |
| `CM_TEMPLATETABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CM_TEMPLATETABLE_ID` | relationships → ADEMPIERE__CM_TEMPLATETABLE."CM_TEMPLATETABLE_ID" | foreign-key | foreign key CMTTABLE_CMCONTAINERTABLE | — |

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
