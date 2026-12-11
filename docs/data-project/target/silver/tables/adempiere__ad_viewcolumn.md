---
title: "ADEMPIERE__AD_VIEWCOLUMN"
order: 415
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.aef442
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_VIEWCOLUMN

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_VIEWCOLUMN](../../../source/tables/adempiere.ad_viewcolumn.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_VIEWCOLUMN` |
| Relation | `silver_ADEMPIERE.AD_VIEWCOLUMN` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_VIEWCOLUMN.sql` |
| Materialized | table |
| Key | AD_VIEWCOLUMN_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_VIEWCOLUMN.AD_CLIENT_ID](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_VIEWCOLUMN.AD_ORG_ID](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."ad_org_id"` |
| `AD_VIEWCOLUMN_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_VIEWCOLUMN.AD_VIEWCOLUMN_ID](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."ad_viewcolumn_id"` |
| `AD_VIEWCOLUMN_UU` | `varchar` |  |  | [ADEMPIERE.AD_VIEWCOLUMN.AD_VIEWCOLUMN_UU](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."ad_viewcolumn_uu"` |
| `AD_VIEWCOMPONENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_VIEWCOMPONENT."AD_VIEWCOMPONENT_ID" | [ADEMPIERE.AD_VIEWCOLUMN.AD_VIEWCOMPONENT_ID](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."ad_viewcomponent_id"` |
| `COLUMNNAME` | `varchar` |  | not_null | [ADEMPIERE.AD_VIEWCOLUMN.COLUMNNAME](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."columnname"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_VIEWCOLUMN.CREATED](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_VIEWCOLUMN.CREATEDBY](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."createdby"` |
| `DBDATATYPE` | `varchar` |  | accepted_values ['B', 'C', 'D', 'I', 'L', 'N', 'T', 'V'] | [ADEMPIERE.AD_VIEWCOLUMN.DBDATATYPE](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."dbdatatype"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_VIEWCOLUMN.DESCRIPTION](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."description"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_VIEWCOLUMN.ENTITYTYPE](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."entitytype"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_VIEWCOLUMN.HELP](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."help"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_VIEWCOLUMN.ISACTIVE](../../../source/tables/adempiere.ad_viewcolumn.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_VIEWCOLUMN.UPDATED](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_VIEWCOLUMN.UPDATEDBY](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."updatedby"` |
| `SEQNO` | `bigint` |  |  | [ADEMPIERE.AD_VIEWCOLUMN.SEQNO](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."seqno"` |
| `COLUMNSQL` | `varchar` |  |  | [ADEMPIERE.AD_VIEWCOLUMN.COLUMNSQL](../../../source/tables/adempiere.ad_viewcolumn.md) | `latest."columnsql"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_VIEWCOLUMN_ID` | unique | primary-key | the source's primary key | — |
| `AD_VIEWCOLUMN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_VIEWCOMPONENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_VIEWCOMPONENT_ID` | relationships → ADEMPIERE__AD_VIEWCOMPONENT."AD_VIEWCOMPONENT_ID" | foreign-key | foreign key ADVIEWCOMPONENT_ADVIEWCOLUMN | — |
| `COLUMNNAME` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DBDATATYPE` | accepted_values ['B', 'C', 'D', 'I', 'L', 'N', 'T', 'V'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADVIEWCOLUMN | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |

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
