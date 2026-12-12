---
title: "ADEMPIERE__M_SHIPPINGPROCESSORCFG"
order: 918
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.579d0d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_SHIPPINGPROCESSORCFG

The silver table `silver_ADEMPIERE.M_SHIPPINGPROCESSORCFG` holds the source table `ADEMPIERE.M_SHIPPINGPROCESSORCFG` cleaned and typed for use: 19 column(s) checked by 12 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_SHIPPINGPROCESSORCFG](../../../source/data-model/m/m_shippingprocessorcfg.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_SHIPPINGPROCESSORCFG` |
| Relation | `silver_ADEMPIERE.M_SHIPPINGPROCESSORCFG` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_SHIPPINGPROCESSORCFG.sql` |
| Materialized | table |
| Key | M_SHIPPINGPROCESSORCFG_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.AD_CLIENT_ID](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.AD_ORG_ID](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.CREATED](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.CREATEDBY](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.DESCRIPTION](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."description"` |
| `HOSTADDRESS` | `varchar` | not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.HOSTADDRESS](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."hostaddress"` |
| `HOSTPORT` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.HOSTPORT](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."hostport"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.ISACTIVE](../../../source/data-model/m/m_shippingprocessorcfg.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.NAME](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."name"` |
| `PROXYADDRESS` | `varchar` |  | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.PROXYADDRESS](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."proxyaddress"` |
| `PROXYLOGON` | `varchar` |  | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.PROXYLOGON](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."proxylogon"` |
| `PROXYPASSWORD` | `varchar` |  | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.PROXYPASSWORD](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."proxypassword"` |
| `PROXYPORT` | `bigint` |  | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.PROXYPORT](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."proxyport"` |
| `SERVICEPATH` | `varchar` |  | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.SERVICEPATH](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."servicepath"` |
| `SHIPPINGPROCESSORCLASS` | `varchar` |  | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.SHIPPINGPROCESSORCLASS](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."shippingprocessorclass"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.UPDATED](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.UPDATEDBY](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."updatedby"` |
| `M_SHIPPINGPROCESSORCFG_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.M_SHIPPINGPROCESSORCFG_ID](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."m_shippingprocessorcfg_id"` |
| `M_SHIPPINGPROCESSORCFG_UU` | `varchar` |  | [ADEMPIERE.M_SHIPPINGPROCESSORCFG.M_SHIPPINGPROCESSORCFG_UU](../../../source/data-model/m/m_shippingprocessorcfg.md) | `latest."m_shippingprocessorcfg_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `HOSTADDRESS` | not_null | not-null | the source column is NOT NULL |
| `HOSTPORT` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_SHIPPINGPROCESSORCFG_ID` | unique | primary-key | the source's primary key |
| `M_SHIPPINGPROCESSORCFG_ID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_SHIPPINGPROCESSORCFG') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_SHIPPINGPROCESSORCFG') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_SHIPPINGPROCESSORCFG_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HOSTADDRESS",
    "HOSTPORT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "PROXYADDRESS",
    "PROXYLOGON",
    "PROXYPASSWORD",
    "PROXYPORT",
    "SERVICEPATH",
    "SHIPPINGPROCESSORCLASS",
    "UPDATED",
    "UPDATEDBY",
    "M_SHIPPINGPROCESSORCFG_ID",
    "M_SHIPPINGPROCESSORCFG_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
