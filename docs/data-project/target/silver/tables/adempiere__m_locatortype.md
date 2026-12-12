---
title: "ADEMPIERE__M_LOCATORTYPE"
order: 852
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.5db2c5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_LOCATORTYPE

The silver table `silver_ADEMPIERE.M_LOCATORTYPE` holds the source table `ADEMPIERE.M_LOCATORTYPE` cleaned and typed for use: 15 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_LOCATORTYPE](../../../source/data-model/m/m_locatortype.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_LOCATORTYPE` |
| Relation | `silver_ADEMPIERE.M_LOCATORTYPE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_LOCATORTYPE.sql` |
| Materialized | table |
| Key | M_LOCATORTYPE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.M_LOCATORTYPE.AD_CLIENT_ID](../../../source/data-model/m/m_locatortype.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_LOCATORTYPE.AD_ORG_ID](../../../source/data-model/m/m_locatortype.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_LOCATORTYPE.CREATED](../../../source/data-model/m/m_locatortype.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_LOCATORTYPE.CREATEDBY](../../../source/data-model/m/m_locatortype.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_LOCATORTYPE.DESCRIPTION](../../../source/data-model/m/m_locatortype.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.M_LOCATORTYPE.HELP](../../../source/data-model/m/m_locatortype.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_LOCATORTYPE.ISACTIVE](../../../source/data-model/m/m_locatortype.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAVAILABLEFORREPLENISHMENT` | `boolean` | not_null | [ADEMPIERE.M_LOCATORTYPE.ISAVAILABLEFORREPLENISHMENT](../../../source/data-model/m/m_locatortype.md) | `CASE latest."isavailableforreplenishment" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAVAILABLEFORRESERVATION` | `boolean` | not_null | [ADEMPIERE.M_LOCATORTYPE.ISAVAILABLEFORRESERVATION](../../../source/data-model/m/m_locatortype.md) | `CASE latest."isavailableforreservation" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAVAILABLEFORSHIPPING` | `boolean` | not_null | [ADEMPIERE.M_LOCATORTYPE.ISAVAILABLEFORSHIPPING](../../../source/data-model/m/m_locatortype.md) | `CASE latest."isavailableforshipping" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_LOCATORTYPE_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_LOCATORTYPE.M_LOCATORTYPE_ID](../../../source/data-model/m/m_locatortype.md) | `latest."m_locatortype_id"` |
| `M_LOCATORTYPE_UU` | `varchar` |  | [ADEMPIERE.M_LOCATORTYPE.M_LOCATORTYPE_UU](../../../source/data-model/m/m_locatortype.md) | `latest."m_locatortype_uu"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_LOCATORTYPE.NAME](../../../source/data-model/m/m_locatortype.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_LOCATORTYPE.UPDATED](../../../source/data-model/m/m_locatortype.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_LOCATORTYPE.UPDATEDBY](../../../source/data-model/m/m_locatortype.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_MLOCATORTYPE |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_MLOCATORTYPE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_MLOCATORTYPE |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISAVAILABLEFORREPLENISHMENT` | not_null | not-null | the source column is NOT NULL |
| `ISAVAILABLEFORRESERVATION` | not_null | not-null | the source column is NOT NULL |
| `ISAVAILABLEFORSHIPPING` | not_null | not-null | the source column is NOT NULL |
| `M_LOCATORTYPE_ID` | unique | primary-key | the source's primary key |
| `M_LOCATORTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_MLOCATORTYPE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_LOCATORTYPE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_LOCATORTYPE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_LOCATORTYPE_ID"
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
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISAVAILABLEFORREPLENISHMENT" when 'Y' then true when 'N' then false end as "ISAVAILABLEFORREPLENISHMENT",
    case "ISAVAILABLEFORRESERVATION" when 'Y' then true when 'N' then false end as "ISAVAILABLEFORRESERVATION",
    case "ISAVAILABLEFORSHIPPING" when 'Y' then true when 'N' then false end as "ISAVAILABLEFORSHIPPING",
    "M_LOCATORTYPE_ID",
    "M_LOCATORTYPE_UU",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
