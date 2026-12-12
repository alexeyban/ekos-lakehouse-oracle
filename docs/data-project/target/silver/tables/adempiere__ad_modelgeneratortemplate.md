---
title: "ADEMPIERE__AD_MODELGENERATORTEMPLATE"
order: 279
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f8e7f2
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_MODELGENERATORTEMPLATE

The silver table `silver_ADEMPIERE.AD_MODELGENERATORTEMPLATE` holds the source table `ADEMPIERE.AD_MODELGENERATORTEMPLATE` cleaned and typed for use: 15 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_MODELGENERATORTEMPLATE](../../../source/data-model/ad/ad_modelgeneratortemplate.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_MODELGENERATORTEMPLATE` |
| Relation | `silver_ADEMPIERE.AD_MODELGENERATORTEMPLATE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_MODELGENERATORTEMPLATE.sql` |
| Materialized | table |
| Key | AD_MODELGENERATORTEMPLATE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.AD_CLIENT_ID](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."ad_client_id"` |
| `AD_MODELGENERATORTEMPLATE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.AD_MODELGENERATORTEMPLATE_ID](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."ad_modelgeneratortemplate_id"` |
| `AD_MODELGENERATORTEMPLATE_UU` | `varchar` |  | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.AD_MODELGENERATORTEMPLATE_UU](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."ad_modelgeneratortemplate_uu"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.AD_ORG_ID](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."ad_org_id"` |
| `COLUMNENTITYTYPE` | `varchar` |  | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.COLUMNENTITYTYPE](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."columnentitytype"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.CREATED](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.CREATEDBY](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."createdby"` |
| `FOLDER` | `varchar` |  | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.FOLDER](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."folder"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.ISACTIVE](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.NAME](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."name"` |
| `PACKAGENAME` | `varchar` |  | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.PACKAGENAME](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."packagename"` |
| `TABLEENTITYTYPE` | `varchar` |  | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.TABLEENTITYTYPE](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."tableentitytype"` |
| `TABLENAME` | `varchar` |  | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.TABLENAME](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."tablename"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.UPDATED](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_MODELGENERATORTEMPLATE.UPDATEDBY](../../../source/data-model/ad/ad_modelgeneratortemplate.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADMODELGENERATORTEMPL |
| `AD_MODELGENERATORTEMPLATE_ID` | unique | primary-key | the source's primary key |
| `AD_MODELGENERATORTEMPLATE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADMODELGENERATORTEMPLATE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADMODELGENERATORTEMP |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADMODELGENERATORTEMP |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_MODELGENERATORTEMPLATE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_MODELGENERATORTEMPLATE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_MODELGENERATORTEMPLATE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_MODELGENERATORTEMPLATE_ID",
    "AD_MODELGENERATORTEMPLATE_UU",
    "AD_ORG_ID",
    "COLUMNENTITYTYPE",
    "CREATED",
    "CREATEDBY",
    "FOLDER",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "PACKAGENAME",
    "TABLEENTITYTYPE",
    "TABLENAME",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
