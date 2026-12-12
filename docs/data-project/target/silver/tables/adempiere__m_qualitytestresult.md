---
title: "ADEMPIERE__M_QUALITYTESTRESULT"
order: 898
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e27667
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_QUALITYTESTRESULT

The silver table `silver_ADEMPIERE.M_QUALITYTESTRESULT` holds the source table `ADEMPIERE.M_QUALITYTESTRESULT` cleaned and typed for use: 14 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.M_QUALITYTESTRESULT](../../../source/data-model/m/m_qualitytestresult.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_QUALITYTESTRESULT` |
| Relation | `silver_ADEMPIERE.M_QUALITYTESTRESULT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_QUALITYTESTRESULT.sql` |
| Materialized | table |
| Key | M_QUALITYTESTRESULT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_QUALITYTESTRESULT_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_QUALITYTESTRESULT.M_QUALITYTESTRESULT_ID](../../../source/data-model/m/m_qualitytestresult.md) | `latest."m_qualitytestresult_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_QUALITYTESTRESULT.AD_CLIENT_ID](../../../source/data-model/m/m_qualitytestresult.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_QUALITYTESTRESULT.AD_ORG_ID](../../../source/data-model/m/m_qualitytestresult.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_QUALITYTESTRESULT.CREATED](../../../source/data-model/m/m_qualitytestresult.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_QUALITYTESTRESULT.CREATEDBY](../../../source/data-model/m/m_qualitytestresult.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_QUALITYTESTRESULT.ISACTIVE](../../../source/data-model/m/m_qualitytestresult.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_QUALITYTESTRESULT.UPDATED](../../../source/data-model/m/m_qualitytestresult.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_QUALITYTESTRESULT.UPDATEDBY](../../../source/data-model/m/m_qualitytestresult.md) | `latest."updatedby"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_QUALITYTESTRESULT.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/m/m_qualitytestresult.md) | `latest."m_attributesetinstance_id"` |
| `M_QUALITYTEST_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_QUALITYTEST."M_QUALITYTEST_ID" | [ADEMPIERE.M_QUALITYTESTRESULT.M_QUALITYTEST_ID](../../../source/data-model/m/m_qualitytestresult.md) | `latest."m_qualitytest_id"` |
| `ISQCPASS` | `boolean` | not_null | [ADEMPIERE.M_QUALITYTESTRESULT.ISQCPASS](../../../source/data-model/m/m_qualitytestresult.md) | `CASE latest."isqcpass" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RESULT` | `varchar` |  | [ADEMPIERE.M_QUALITYTESTRESULT.RESULT](../../../source/data-model/m/m_qualitytestresult.md) | `latest."result"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_QUALITYTESTRESULT.PROCESSED](../../../source/data-model/m/m_qualitytestresult.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_QUALITYTESTRESULT_UU` | `varchar` |  | [ADEMPIERE.M_QUALITYTESTRESULT.M_QUALITYTESTRESULT_UU](../../../source/data-model/m/m_qualitytestresult.md) | `latest."m_qualitytestresult_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_QUALITYTESTRESULT_ID` | unique | primary-key | the source's primary key |
| `M_QUALITYTESTRESULT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_MQUALITY |
| `M_QUALITYTEST_ID` | not_null | not-null | the source column is NOT NULL |
| `M_QUALITYTEST_ID` | relationships → ADEMPIERE__M_QUALITYTEST."M_QUALITYTEST_ID" | foreign-key | foreign key MQUALITYTEST_MQUALITYTESTRESUL |
| `ISQCPASS` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_QUALITYTESTRESULT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_QUALITYTESTRESULT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_QUALITYTESTRESULT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_QUALITYTESTRESULT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_QUALITYTEST_ID",
    case "ISQCPASS" when 'Y' then true when 'N' then false end as "ISQCPASS",
    "RESULT",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "M_QUALITYTESTRESULT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
