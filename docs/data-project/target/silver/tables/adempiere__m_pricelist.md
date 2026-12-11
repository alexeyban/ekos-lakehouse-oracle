---
title: "ADEMPIERE__M_PRICELIST"
order: 869
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.df5657
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_PRICELIST

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRICELIST](../../../source/tables/adempiere.m_pricelist.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRICELIST` |
| Relation | `silver_ADEMPIERE.M_PRICELIST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRICELIST.sql` |
| Materialized | table |
| Key | M_PRICELIST_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_PRICELIST_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_PRICELIST.M_PRICELIST_ID](../../../source/tables/adempiere.m_pricelist.md) | `latest."m_pricelist_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PRICELIST.AD_CLIENT_ID](../../../source/tables/adempiere.m_pricelist.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_PRICELIST.AD_ORG_ID](../../../source/tables/adempiere.m_pricelist.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_PRICELIST.ISACTIVE](../../../source/tables/adempiere.m_pricelist.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRICELIST.CREATED](../../../source/tables/adempiere.m_pricelist.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRICELIST.CREATEDBY](../../../source/tables/adempiere.m_pricelist.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRICELIST.UPDATED](../../../source/tables/adempiere.m_pricelist.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_PRICELIST.UPDATEDBY](../../../source/tables/adempiere.m_pricelist.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.M_PRICELIST.NAME](../../../source/tables/adempiere.m_pricelist.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_PRICELIST.DESCRIPTION](../../../source/tables/adempiere.m_pricelist.md) | `latest."description"` |
| `BASEPRICELIST_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.M_PRICELIST.BASEPRICELIST_ID](../../../source/tables/adempiere.m_pricelist.md) | `latest."basepricelist_id"` |
| `ISTAXINCLUDED` | `boolean` |  | not_null | [ADEMPIERE.M_PRICELIST.ISTAXINCLUDED](../../../source/tables/adempiere.m_pricelist.md) | `CASE latest."istaxincluded" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSOPRICELIST` | `boolean` |  | not_null | [ADEMPIERE.M_PRICELIST.ISSOPRICELIST](../../../source/tables/adempiere.m_pricelist.md) | `CASE latest."issopricelist" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.M_PRICELIST.ISDEFAULT](../../../source/tables/adempiere.m_pricelist.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.M_PRICELIST.C_CURRENCY_ID](../../../source/tables/adempiere.m_pricelist.md) | `latest."c_currency_id"` |
| `ENFORCEPRICELIMIT` | `boolean` |  | not_null | [ADEMPIERE.M_PRICELIST.ENFORCEPRICELIMIT](../../../source/tables/adempiere.m_pricelist.md) | `CASE latest."enforcepricelimit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PRICEPRECISION` | `bigint` |  | not_null | [ADEMPIERE.M_PRICELIST.PRICEPRECISION](../../../source/tables/adempiere.m_pricelist.md) | `latest."priceprecision"` |
| `ISMANDATORY` | `boolean` |  |  | [ADEMPIERE.M_PRICELIST.ISMANDATORY](../../../source/tables/adempiere.m_pricelist.md) | `CASE latest."ismandatory" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPRESENTFORPRODUCT` | `boolean` |  |  | [ADEMPIERE.M_PRICELIST.ISPRESENTFORPRODUCT](../../../source/tables/adempiere.m_pricelist.md) | `CASE latest."ispresentforproduct" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRICELIST_UU` | `varchar` |  |  | [ADEMPIERE.M_PRICELIST.M_PRICELIST_UU](../../../source/tables/adempiere.m_pricelist.md) | `latest."m_pricelist_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_PRICELIST_ID` | unique | primary-key | the source's primary key | — |
| `M_PRICELIST_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `BASEPRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key BASEPRICELIST | — |
| `ISTAXINCLUDED` | not_null | not-null | the source column is NOT NULL | — |
| `ISSOPRICELIST` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_MPRICELIST | — |
| `ENFORCEPRICELIMIT` | not_null | not-null | the source column is NOT NULL | — |
| `PRICEPRECISION` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRICELIST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRICELIST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_PRICELIST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_PRICELIST_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "BASEPRICELIST_ID",
    case "ISTAXINCLUDED" when 'Y' then true when 'N' then false end as "ISTAXINCLUDED",
    case "ISSOPRICELIST" when 'Y' then true when 'N' then false end as "ISSOPRICELIST",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "C_CURRENCY_ID",
    case "ENFORCEPRICELIMIT" when 'Y' then true when 'N' then false end as "ENFORCEPRICELIMIT",
    "PRICEPRECISION",
    case "ISMANDATORY" when 'Y' then true when 'N' then false end as "ISMANDATORY",
    case "ISPRESENTFORPRODUCT" when 'Y' then true when 'N' then false end as "ISPRESENTFORPRODUCT",
    "M_PRICELIST_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
