---
title: "ADEMPIERE__M_ATTRIBUTEINSTANCE"
order: 806
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.08c5a5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_ATTRIBUTEINSTANCE

|  |  |
|---|---|
| Source | [ADEMPIERE.M_ATTRIBUTEINSTANCE](../../../source/tables/adempiere.m_attributeinstance.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_ATTRIBUTEINSTANCE` |
| Relation | `silver_ADEMPIERE.M_ATTRIBUTEINSTANCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_ATTRIBUTEINSTANCE.sql` |
| Materialized | table |
| Key | M_ATTRIBUTESETINSTANCE_ID, M_ATTRIBUTE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.M_ATTRIBUTEINSTANCE.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."m_attributesetinstance_id"` |
| `M_ATTRIBUTE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID" | [ADEMPIERE.M_ATTRIBUTEINSTANCE.M_ATTRIBUTE_ID](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."m_attribute_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCE.AD_CLIENT_ID](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCE.AD_ORG_ID](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCE.ISACTIVE](../../../source/tables/adempiere.m_attributeinstance.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCE.CREATED](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCE.CREATEDBY](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCE.UPDATED](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_ATTRIBUTEINSTANCE.UPDATEDBY](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."updatedby"` |
| `M_ATTRIBUTEVALUE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTEVALUE."M_ATTRIBUTEVALUE_ID" | [ADEMPIERE.M_ATTRIBUTEINSTANCE.M_ATTRIBUTEVALUE_ID](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."m_attributevalue_id"` |
| `VALUE` | `varchar` |  |  | [ADEMPIERE.M_ATTRIBUTEINSTANCE.VALUE](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."value"` |
| `VALUENUMBER` | `decimal(38,10)` |  |  | [ADEMPIERE.M_ATTRIBUTEINSTANCE.VALUENUMBER](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."valuenumber"` |
| `M_ATTRIBUTEINSTANCE_UU` | `varchar` |  |  | [ADEMPIERE.M_ATTRIBUTEINSTANCE.M_ATTRIBUTEINSTANCE_UU](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."m_attributeinstance_uu"` |
| `VALUEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.M_ATTRIBUTEINSTANCE.VALUEDATE](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."valuedate"` |
| `VALUEMULTIPLESELECTION` | `varchar` |  |  | [ADEMPIERE.M_ATTRIBUTEINSTANCE.VALUEMULTIPLESELECTION](../../../source/tables/adempiere.m_attributeinstance.md) | `latest."valuemultipleselection"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| _model_ | unique combination (M_ATTRIBUTESETINSTANCE_ID, M_ATTRIBUTE_ID) | primary-key | the source's primary key | — |
| `M_ATTRIBUTESETINSTANCE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST__MATTRINST | — |
| `M_ATTRIBUTE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTE_ID` | relationships → ADEMPIERE__M_ATTRIBUTE."M_ATTRIBUTE_ID" | foreign-key | foreign key MATTRIBUTE_MATTRIBUTEINST | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_ATTRIBUTEVALUE_ID` | relationships → ADEMPIERE__M_ATTRIBUTEVALUE."M_ATTRIBUTEVALUE_ID" | foreign-key | foreign key MATTRIBUTEVALUE_MATTRINST | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_ATTRIBUTEINSTANCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_ATTRIBUTEINSTANCE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_ATTRIBUTESETINSTANCE_ID", "M_ATTRIBUTE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_ATTRIBUTE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_ATTRIBUTEVALUE_ID",
    "VALUE",
    "VALUENUMBER",
    "M_ATTRIBUTEINSTANCE_UU",
    "VALUEDATE",
    "VALUEMULTIPLESELECTION",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
