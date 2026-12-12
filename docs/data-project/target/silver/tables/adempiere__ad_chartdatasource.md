---
title: "ADEMPIERE__AD_CHARTDATASOURCE"
order: 216
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4662a0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_CHARTDATASOURCE

The silver table `silver_ADEMPIERE.AD_CHARTDATASOURCE` holds the source table `ADEMPIERE.AD_CHARTDATASOURCE` cleaned and typed for use: 22 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_CHARTDATASOURCE](../../../source/data-model/ad/ad_chartdatasource.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_CHARTDATASOURCE` |
| Relation | `silver_ADEMPIERE.AD_CHARTDATASOURCE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_CHARTDATASOURCE.sql` |
| Materialized | table |
| Key | AD_CHARTDATASOURCE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CHARTDATASOURCE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_CHARTDATASOURCE.AD_CHARTDATASOURCE_ID](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."ad_chartdatasource_id"` |
| `AD_CHART_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CHART."AD_CHART_ID" | [ADEMPIERE.AD_CHARTDATASOURCE.AD_CHART_ID](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."ad_chart_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_CHARTDATASOURCE.AD_CLIENT_ID](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_CHARTDATASOURCE.AD_ORG_ID](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."ad_org_id"` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_CHARTDATASOURCE.AD_TABLE_ID](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."ad_table_id"` |
| `CATEGORYCOLUMN` | `varchar` |  | [ADEMPIERE.AD_CHARTDATASOURCE.CATEGORYCOLUMN](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."categorycolumn"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_CHARTDATASOURCE.CREATED](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_CHARTDATASOURCE.CREATEDBY](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."createdby"` |
| `DATECOLUMN` | `varchar` |  | [ADEMPIERE.AD_CHARTDATASOURCE.DATECOLUMN](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."datecolumn"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_CHARTDATASOURCE.DESCRIPTION](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."description"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_CHARTDATASOURCE.ENTITYTYPE](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."entitytype"` |
| `FROMCLAUSE` | `varchar` | not_null | [ADEMPIERE.AD_CHARTDATASOURCE.FROMCLAUSE](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."fromclause"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_CHARTDATASOURCE.ISACTIVE](../../../source/data-model/ad/ad_chartdatasource.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `KEYCOLUMN` | `varchar` |  | [ADEMPIERE.AD_CHARTDATASOURCE.KEYCOLUMN](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."keycolumn"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_CHARTDATASOURCE.NAME](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_CHARTDATASOURCE.UPDATED](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_CHARTDATASOURCE.UPDATEDBY](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."updatedby"` |
| `VALUECOLUMN` | `varchar` | not_null | [ADEMPIERE.AD_CHARTDATASOURCE.VALUECOLUMN](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."valuecolumn"` |
| `WHERECLAUSE` | `varchar` |  | [ADEMPIERE.AD_CHARTDATASOURCE.WHERECLAUSE](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."whereclause"` |
| `TIMEOFFSET` | `bigint` |  | [ADEMPIERE.AD_CHARTDATASOURCE.TIMEOFFSET](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."timeoffset"` |
| `SERIESCOLUMN` | `varchar` |  | [ADEMPIERE.AD_CHARTDATASOURCE.SERIESCOLUMN](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."seriescolumn"` |
| `AD_CHARTDATASOURCE_UU` | `varchar` |  | [ADEMPIERE.AD_CHARTDATASOURCE.AD_CHARTDATASOURCE_UU](../../../source/data-model/ad/ad_chartdatasource.md) | `latest."ad_chartdatasource_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CHARTDATASOURCE_ID` | unique | primary-key | the source's primary key |
| `AD_CHARTDATASOURCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CHART_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CHART_ID` | relationships → ADEMPIERE__AD_CHART."AD_CHART_ID" | foreign-key | foreign key ADCHART_ADCHARTDATASOURCE |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADCHARTDATASOURCE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADCHARTDATASOURCE |
| `FROMCLAUSE` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUECOLUMN` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_CHARTDATASOURCE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_CHARTDATASOURCE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_CHARTDATASOURCE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CHARTDATASOURCE_ID",
    "AD_CHART_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_TABLE_ID",
    "CATEGORYCOLUMN",
    "CREATED",
    "CREATEDBY",
    "DATECOLUMN",
    "DESCRIPTION",
    "ENTITYTYPE",
    "FROMCLAUSE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "KEYCOLUMN",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "VALUECOLUMN",
    "WHERECLAUSE",
    "TIMEOFFSET",
    "SERIESCOLUMN",
    "AD_CHARTDATASOURCE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
