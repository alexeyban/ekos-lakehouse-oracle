---
title: "ADEMPIERE__AD_RELATIONTYPE"
order: 333
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f52ab5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_RELATIONTYPE

The silver table `silver_ADEMPIERE.AD_RELATIONTYPE` holds the source table `ADEMPIERE.AD_RELATIONTYPE` cleaned and typed for use: 18 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_RELATIONTYPE](../../../source/data-model/ad/ad_relationtype.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_RELATIONTYPE` |
| Relation | `silver_ADEMPIERE.AD_RELATIONTYPE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_RELATIONTYPE.sql` |
| Materialized | table |
| Key | AD_RELATIONTYPE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_RELATIONTYPE.AD_CLIENT_ID](../../../source/data-model/ad/ad_relationtype.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_RELATIONTYPE.AD_ORG_ID](../../../source/data-model/ad/ad_relationtype.md) | `latest."ad_org_id"` |
| `AD_REFERENCE_SOURCE_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_RELATIONTYPE.AD_REFERENCE_SOURCE_ID](../../../source/data-model/ad/ad_relationtype.md) | `latest."ad_reference_source_id"` |
| `AD_REFERENCE_TARGET_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_RELATIONTYPE.AD_REFERENCE_TARGET_ID](../../../source/data-model/ad/ad_relationtype.md) | `latest."ad_reference_target_id"` |
| `AD_RELATIONTYPE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_RELATIONTYPE.AD_RELATIONTYPE_ID](../../../source/data-model/ad/ad_relationtype.md) | `latest."ad_relationtype_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_RELATIONTYPE.CREATED](../../../source/data-model/ad/ad_relationtype.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_RELATIONTYPE.CREATEDBY](../../../source/data-model/ad/ad_relationtype.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_RELATIONTYPE.DESCRIPTION](../../../source/data-model/ad/ad_relationtype.md) | `latest."description"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_RELATIONTYPE.ISACTIVE](../../../source/data-model/ad/ad_relationtype.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDIRECTED` | `boolean` | not_null | [ADEMPIERE.AD_RELATIONTYPE.ISDIRECTED](../../../source/data-model/ad/ad_relationtype.md) | `CASE latest."isdirected" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_RELATIONTYPE.NAME](../../../source/data-model/ad/ad_relationtype.md) | `latest."name"` |
| `ROLE_SOURCE` | `varchar` | accepted values `Invoice` Invoice, `Order` Order | [ADEMPIERE.AD_RELATIONTYPE.ROLE_SOURCE](../../../source/data-model/ad/ad_relationtype.md) | `latest."role_source"` |
| `ROLE_TARGET` | `varchar` | accepted values `Invoice` Invoice, `Order` Order | [ADEMPIERE.AD_RELATIONTYPE.ROLE_TARGET](../../../source/data-model/ad/ad_relationtype.md) | `latest."role_target"` |
| `TYPE` | `varchar` | not_null, accepted values `E` Explicit, `I` Implicit | [ADEMPIERE.AD_RELATIONTYPE.TYPE](../../../source/data-model/ad/ad_relationtype.md) | `latest."type"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_RELATIONTYPE.UPDATED](../../../source/data-model/ad/ad_relationtype.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_RELATIONTYPE.UPDATEDBY](../../../source/data-model/ad/ad_relationtype.md) | `latest."updatedby"` |
| `AD_RELATIONTYPE_UU` | `varchar` |  | [ADEMPIERE.AD_RELATIONTYPE.AD_RELATIONTYPE_UU](../../../source/data-model/ad/ad_relationtype.md) | `latest."ad_relationtype_uu"` |
| `ENTITYTYPE` | `varchar` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_RELATIONTYPE.ENTITYTYPE](../../../source/data-model/ad/ad_relationtype.md) | `latest."entitytype"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_REFERENCE_SOURCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCESOURCE_ADRELATIONTY |
| `AD_REFERENCE_TARGET_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCETARGET_ADRELATIONTY |
| `AD_RELATIONTYPE_ID` | unique | primary-key | the source's primary key |
| `AD_RELATIONTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `ISDIRECTED` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ROLE_SOURCE` | accepted values `Invoice` Invoice, `Order` Order | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ROLE_TARGET` | accepted values `Invoice` Invoice, `Order` Order | code-list | the application model's list (code-declared; the dictionary can add values) |
| `TYPE` | not_null | not-null | the source column is NOT NULL |
| `TYPE` | accepted values `E` Explicit, `I` Implicit | code-list | the application model's list (code-declared; the dictionary can add values) |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYTYPE_ADRELATIONTYPE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_RELATIONTYPE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_RELATIONTYPE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_RELATIONTYPE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_REFERENCE_SOURCE_ID",
    "AD_REFERENCE_TARGET_ID",
    "AD_RELATIONTYPE_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISDIRECTED" when 'Y' then true when 'N' then false end as "ISDIRECTED",
    "NAME",
    "ROLE_SOURCE",
    "ROLE_TARGET",
    "TYPE",
    "UPDATED",
    "UPDATEDBY",
    "AD_RELATIONTYPE_UU",
    "ENTITYTYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
