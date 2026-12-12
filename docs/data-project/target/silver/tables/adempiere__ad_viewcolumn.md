---
title: "ADEMPIERE__AD_VIEWCOLUMN"
order: 415
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.2b7285
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_VIEWCOLUMN

The silver table `silver_ADEMPIERE.AD_VIEWCOLUMN` holds the source table `ADEMPIERE.AD_VIEWCOLUMN` cleaned and typed for use: 17 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_VIEWCOLUMN](../../../source/data-model/ad/ad_viewcolumn.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_VIEWCOLUMN` |
| Relation | `silver_ADEMPIERE.AD_VIEWCOLUMN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_VIEWCOLUMN.sql` |
| Materialized | table |
| Key | AD_VIEWCOLUMN_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_VIEWCOLUMN.AD_CLIENT_ID](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_VIEWCOLUMN.AD_ORG_ID](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."ad_org_id"` |
| `AD_VIEWCOLUMN_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_VIEWCOLUMN.AD_VIEWCOLUMN_ID](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."ad_viewcolumn_id"` |
| `AD_VIEWCOLUMN_UU` | `varchar` |  | [ADEMPIERE.AD_VIEWCOLUMN.AD_VIEWCOLUMN_UU](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."ad_viewcolumn_uu"` |
| `AD_VIEWCOMPONENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_VIEWCOMPONENT."AD_VIEWCOMPONENT_ID" | [ADEMPIERE.AD_VIEWCOLUMN.AD_VIEWCOMPONENT_ID](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."ad_viewcomponent_id"` |
| `COLUMNNAME` | `varchar` | not_null | [ADEMPIERE.AD_VIEWCOLUMN.COLUMNNAME](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."columnname"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_VIEWCOLUMN.CREATED](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_VIEWCOLUMN.CREATEDBY](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."createdby"` |
| `DBDATATYPE` | `varchar` | accepted values `B` Binary LOB, `C` Character Fixed, `D` Decimal, `I` Integer, `L` Character LOB, `N` Number, `T` Timestamp, `V` Character Variable | [ADEMPIERE.AD_VIEWCOLUMN.DBDATATYPE](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."dbdatatype"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_VIEWCOLUMN.DESCRIPTION](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."description"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_VIEWCOLUMN.ENTITYTYPE](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."entitytype"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_VIEWCOLUMN.HELP](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_VIEWCOLUMN.ISACTIVE](../../../source/data-model/ad/ad_viewcolumn.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_VIEWCOLUMN.UPDATED](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_VIEWCOLUMN.UPDATEDBY](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."updatedby"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_VIEWCOLUMN.SEQNO](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."seqno"` |
| `COLUMNSQL` | `varchar` |  | [ADEMPIERE.AD_VIEWCOLUMN.COLUMNSQL](../../../source/data-model/ad/ad_viewcolumn.md) | `latest."columnsql"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_VIEWCOLUMN_ID` | unique | primary-key | the source's primary key |
| `AD_VIEWCOLUMN_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_VIEWCOMPONENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_VIEWCOMPONENT_ID` | relationships → ADEMPIERE__AD_VIEWCOMPONENT."AD_VIEWCOMPONENT_ID" | foreign-key | foreign key ADVIEWCOMPONENT_ADVIEWCOLUMN |
| `COLUMNNAME` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DBDATATYPE` | accepted values `B` Binary LOB, `C` Character Fixed, `D` Decimal, `I` Integer, `L` Character LOB, `N` Number, `T` Timestamp, `V` Character Variable | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADVIEWCOLUMN |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_VIEWCOLUMN') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_VIEWCOLUMN') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_VIEWCOLUMN_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_VIEWCOLUMN_ID",
    "AD_VIEWCOLUMN_UU",
    "AD_VIEWCOMPONENT_ID",
    "COLUMNNAME",
    "CREATED",
    "CREATEDBY",
    "DBDATATYPE",
    "DESCRIPTION",
    "ENTITYTYPE",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "SEQNO",
    "COLUMNSQL",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
