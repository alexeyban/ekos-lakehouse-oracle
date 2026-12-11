---
title: "ADEMPIERE__M_PRICELIST_VERSION_TRL"
order: 872
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.857c44
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_PRICELIST_VERSION_TRL

|  |  |
|---|---|
| Source | [ADEMPIERE.M_PRICELIST_VERSION_TRL](../../../source/tables/adempiere.m_pricelist_version_trl.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_PRICELIST_VERSION_TRL` |
| Relation | `silver_ADEMPIERE.M_PRICELIST_VERSION_TRL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_PRICELIST_VERSION_TRL.sql` |
| Materialized | table |
| Key | AD_LANGUAGE, M_PRICELIST_VERSION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.M_PRICELIST_VERSION_TRL.AD_CLIENT_ID](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `latest."ad_client_id"` |
| `AD_LANGUAGE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | [ADEMPIERE.M_PRICELIST_VERSION_TRL.AD_LANGUAGE](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `latest."ad_language"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.M_PRICELIST_VERSION_TRL.AD_ORG_ID](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRICELIST_VERSION_TRL.CREATED](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_PRICELIST_VERSION_TRL.CREATEDBY](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_PRICELIST_VERSION_TRL.ISACTIVE](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTRANSLATED` | `boolean` |  | not_null | [ADEMPIERE.M_PRICELIST_VERSION_TRL.ISTRANSLATED](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `CASE latest."istranslated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRICELIST_VERSION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID" | [ADEMPIERE.M_PRICELIST_VERSION_TRL.M_PRICELIST_VERSION_ID](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `latest."m_pricelist_version_id"` |
| `M_PRICELIST_VERSION_TRL_UU` | `varchar` |  |  | [ADEMPIERE.M_PRICELIST_VERSION_TRL.M_PRICELIST_VERSION_TRL_UU](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `latest."m_pricelist_version_trl_uu"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.M_PRICELIST_VERSION_TRL.NAME](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_PRICELIST_VERSION_TRL.UPDATED](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_PRICELIST_VERSION_TRL.UPDATEDBY](../../../source/tables/adempiere.m_pricelist_version_trl.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (AD_LANGUAGE, M_PRICELIST_VERSION_ID) | primary-key | the source's primary key | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_MPRICELISTVERSIONTRL | — |
| `AD_LANGUAGE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_LANGUAGE` | relationships → ADEMPIERE__AD_LANGUAGE."AD_LANGUAGE" | foreign-key | foreign key ADLANGUAGE_MPRICELISTVERSIONTR | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_MPRICELISTVERSIONTRL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_MPRICELISTVERSIONTRL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISTRANSLATED` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRICELIST_VERSION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRICELIST_VERSION_ID` | relationships → ADEMPIERE__M_PRICELIST_VERSION."M_PRICELIST_VERSION_ID" | foreign-key | foreign key MPRICELISTVERSION_MPRICELISTVE | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_MPRICELISTVERSIONTRL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_PRICELIST_VERSION_TRL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_PRICELIST_VERSION_TRL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_LANGUAGE", "M_PRICELIST_VERSION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_LANGUAGE",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISTRANSLATED" when 'Y' then true when 'N' then false end as "ISTRANSLATED",
    "M_PRICELIST_VERSION_ID",
    "M_PRICELIST_VERSION_TRL_UU",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
