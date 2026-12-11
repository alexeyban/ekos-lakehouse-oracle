---
title: "ADEMPIERE__AD_CHART"
order: 215
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.14a4c1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_CHART

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_CHART](../../../source/tables/adempiere.ad_chart.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_CHART` |
| Relation | `silver_ADEMPIERE.AD_CHART` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_CHART.sql` |
| Materialized | table |
| Key | AD_CHART_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CHART_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_CHART.AD_CHART_ID](../../../source/tables/adempiere.ad_chart.md) | `latest."ad_chart_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_CHART.AD_CLIENT_ID](../../../source/tables/adempiere.ad_chart.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_CHART.AD_ORG_ID](../../../source/tables/adempiere.ad_chart.md) | `latest."ad_org_id"` |
| `CHARTTYPE` | `varchar` |  | not_null, accepted_values ['AC', 'AS', 'B3', 'B4', 'BC', 'BS', 'L3', 'LC', 'P3', 'PC', 'RC', 'WC'] | [ADEMPIERE.AD_CHART.CHARTTYPE](../../../source/tables/adempiere.ad_chart.md) | `latest."charttype"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_CHART.CREATED](../../../source/tables/adempiere.ad_chart.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_CHART.CREATEDBY](../../../source/tables/adempiere.ad_chart.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_CHART.DESCRIPTION](../../../source/tables/adempiere.ad_chart.md) | `latest."description"` |
| `ISACTIVE` | `boolean` |  |  | [ADEMPIERE.AD_CHART.ISACTIVE](../../../source/tables/adempiere.ad_chart.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_CHART.NAME](../../../source/tables/adempiere.ad_chart.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_CHART.UPDATED](../../../source/tables/adempiere.ad_chart.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_CHART.UPDATEDBY](../../../source/tables/adempiere.ad_chart.md) | `latest."updatedby"` |
| `WINHEIGHT` | `bigint` |  |  | [ADEMPIERE.AD_CHART.WINHEIGHT](../../../source/tables/adempiere.ad_chart.md) | `latest."winheight"` |
| `ISDISPLAYLEGEND` | `boolean` |  | not_null | [ADEMPIERE.AD_CHART.ISDISPLAYLEGEND](../../../source/tables/adempiere.ad_chart.md) | `CASE latest."isdisplaylegend" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CHARTORIENTATION` | `varchar` |  | not_null, accepted_values ['H', 'V'] | [ADEMPIERE.AD_CHART.CHARTORIENTATION](../../../source/tables/adempiere.ad_chart.md) | `latest."chartorientation"` |
| `ISTIMESERIES` | `boolean` |  | not_null | [ADEMPIERE.AD_CHART.ISTIMESERIES](../../../source/tables/adempiere.ad_chart.md) | `CASE latest."istimeseries" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TIMEUNIT` | `varchar` |  | accepted_values ['D', 'M', 'Q', 'W', 'Y'] | [ADEMPIERE.AD_CHART.TIMEUNIT](../../../source/tables/adempiere.ad_chart.md) | `latest."timeunit"` |
| `TIMESCOPE` | `bigint` |  |  | [ADEMPIERE.AD_CHART.TIMESCOPE](../../../source/tables/adempiere.ad_chart.md) | `latest."timescope"` |
| `DOMAINLABEL` | `varchar` |  |  | [ADEMPIERE.AD_CHART.DOMAINLABEL](../../../source/tables/adempiere.ad_chart.md) | `latest."domainlabel"` |
| `RANGELABEL` | `varchar` |  |  | [ADEMPIERE.AD_CHART.RANGELABEL](../../../source/tables/adempiere.ad_chart.md) | `latest."rangelabel"` |
| `AD_CHART_UU` | `varchar` |  |  | [ADEMPIERE.AD_CHART.AD_CHART_UU](../../../source/tables/adempiere.ad_chart.md) | `latest."ad_chart_uu"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_CHART.ENTITYTYPE](../../../source/tables/adempiere.ad_chart.md) | `latest."entitytype"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CHART_ID` | unique | primary-key | the source's primary key | — |
| `AD_CHART_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CHARTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `CHARTTYPE` | accepted_values ['AC', 'AS', 'B3', 'B4', 'BC', 'BS', 'L3', 'LC', 'P3', 'PC', 'RC', 'WC'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISDISPLAYLEGEND` | not_null | not-null | the source column is NOT NULL | — |
| `CHARTORIENTATION` | not_null | not-null | the source column is NOT NULL | — |
| `CHARTORIENTATION` | accepted_values ['H', 'V'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISTIMESERIES` | not_null | not-null | the source column is NOT NULL | — |
| `TIMEUNIT` | accepted_values ['D', 'M', 'Q', 'W', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADCHART | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_CHART') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_CHART') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_CHART_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CHART_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CHARTTYPE",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "WINHEIGHT",
    case "ISDISPLAYLEGEND" when 'Y' then true when 'N' then false end as "ISDISPLAYLEGEND",
    "CHARTORIENTATION",
    case "ISTIMESERIES" when 'Y' then true when 'N' then false end as "ISTIMESERIES",
    "TIMEUNIT",
    "TIMESCOPE",
    "DOMAINLABEL",
    "RANGELABEL",
    "AD_CHART_UU",
    "ENTITYTYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
