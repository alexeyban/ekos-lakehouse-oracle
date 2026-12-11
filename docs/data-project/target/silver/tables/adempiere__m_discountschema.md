---
title: "ADEMPIERE__M_DISCOUNTSCHEMA"
order: 830
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.f9791a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_DISCOUNTSCHEMA

Trade Discount

|  |  |
|---|---|
| Source | [ADEMPIERE.M_DISCOUNTSCHEMA](../../../source/tables/adempiere.m_discountschema.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_DISCOUNTSCHEMA` |
| Relation | `silver_ADEMPIERE.M_DISCOUNTSCHEMA` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_DISCOUNTSCHEMA.sql` |
| Materialized | table |
| Key | M_DISCOUNTSCHEMA_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_DISCOUNTSCHEMA_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.M_DISCOUNTSCHEMA_ID](../../../source/tables/adempiere.m_discountschema.md) | `latest."m_discountschema_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.AD_CLIENT_ID](../../../source/tables/adempiere.m_discountschema.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.AD_ORG_ID](../../../source/tables/adempiere.m_discountschema.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.ISACTIVE](../../../source/tables/adempiere.m_discountschema.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.CREATED](../../../source/tables/adempiere.m_discountschema.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.CREATEDBY](../../../source/tables/adempiere.m_discountschema.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.UPDATED](../../../source/tables/adempiere.m_discountschema.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.UPDATEDBY](../../../source/tables/adempiere.m_discountschema.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.NAME](../../../source/tables/adempiere.m_discountschema.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_DISCOUNTSCHEMA.DESCRIPTION](../../../source/tables/adempiere.m_discountschema.md) | `latest."description"` |
| `VALIDFROM` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.VALIDFROM](../../../source/tables/adempiere.m_discountschema.md) | `latest."validfrom"` |
| `DISCOUNTTYPE` | `varchar` |  | not_null, accepted_values ['B', 'F', 'P', 'S'] | [ADEMPIERE.M_DISCOUNTSCHEMA.DISCOUNTTYPE](../../../source/tables/adempiere.m_discountschema.md) | `latest."discounttype"` |
| `SCRIPT` | `varchar` |  |  | [ADEMPIERE.M_DISCOUNTSCHEMA.SCRIPT](../../../source/tables/adempiere.m_discountschema.md) | `latest."script"` |
| `FLATDISCOUNT` | `decimal(38,0)` |  |  | [ADEMPIERE.M_DISCOUNTSCHEMA.FLATDISCOUNT](../../../source/tables/adempiere.m_discountschema.md) | `latest."flatdiscount"` |
| `ISQUANTITYBASED` | `boolean` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.ISQUANTITYBASED](../../../source/tables/adempiere.m_discountschema.md) | `CASE latest."isquantitybased" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CUMULATIVELEVEL` | `varchar` |  | accepted_values ['L'] | [ADEMPIERE.M_DISCOUNTSCHEMA.CUMULATIVELEVEL](../../../source/tables/adempiere.m_discountschema.md) | `latest."cumulativelevel"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.M_DISCOUNTSCHEMA.PROCESSING](../../../source/tables/adempiere.m_discountschema.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISBPARTNERFLATDISCOUNT` | `boolean` |  | not_null | [ADEMPIERE.M_DISCOUNTSCHEMA.ISBPARTNERFLATDISCOUNT](../../../source/tables/adempiere.m_discountschema.md) | `CASE latest."isbpartnerflatdiscount" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_DISCOUNTSCHEMA_UU` | `varchar` |  |  | [ADEMPIERE.M_DISCOUNTSCHEMA.M_DISCOUNTSCHEMA_UU](../../../source/tables/adempiere.m_discountschema.md) | `latest."m_discountschema_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_DISCOUNTSCHEMA_ID` | unique | primary-key | the source's primary key | — |
| `M_DISCOUNTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `VALIDFROM` | not_null | not-null | the source column is NOT NULL | — |
| `DISCOUNTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `DISCOUNTTYPE` | accepted_values ['B', 'F', 'P', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISQUANTITYBASED` | not_null | not-null | the source column is NOT NULL | — |
| `CUMULATIVELEVEL` | accepted_values ['L'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISBPARTNERFLATDISCOUNT` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_DISCOUNTSCHEMA') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_DISCOUNTSCHEMA') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_DISCOUNTSCHEMA_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_DISCOUNTSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "VALIDFROM",
    "DISCOUNTTYPE",
    "SCRIPT",
    "FLATDISCOUNT",
    case "ISQUANTITYBASED" when 'Y' then true when 'N' then false end as "ISQUANTITYBASED",
    "CUMULATIVELEVEL",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "ISBPARTNERFLATDISCOUNT" when 'Y' then true when 'N' then false end as "ISBPARTNERFLATDISCOUNT",
    "M_DISCOUNTSCHEMA_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
