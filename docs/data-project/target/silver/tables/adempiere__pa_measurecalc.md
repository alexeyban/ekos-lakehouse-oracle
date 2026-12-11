---
title: "ADEMPIERE__PA_MEASURECALC"
order: 943
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.d485b6
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PA_MEASURECALC

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_MEASURECALC](../../../source/tables/adempiere.pa_measurecalc.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_MEASURECALC` |
| Relation | `silver_ADEMPIERE.PA_MEASURECALC` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_MEASURECALC.sql` |
| Materialized | table |
| Key | PA_MEASURECALC_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `PA_MEASURECALC_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PA_MEASURECALC.PA_MEASURECALC_ID](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."pa_measurecalc_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_MEASURECALC.AD_CLIENT_ID](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_MEASURECALC.AD_ORG_ID](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PA_MEASURECALC.ISACTIVE](../../../source/tables/adempiere.pa_measurecalc.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_MEASURECALC.CREATED](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_MEASURECALC.CREATEDBY](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_MEASURECALC.UPDATED](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_MEASURECALC.UPDATEDBY](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.PA_MEASURECALC.NAME](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PA_MEASURECALC.DESCRIPTION](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."description"` |
| `SELECTCLAUSE` | `varchar` |  | not_null | [ADEMPIERE.PA_MEASURECALC.SELECTCLAUSE](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."selectclause"` |
| `WHERECLAUSE` | `varchar` |  | not_null | [ADEMPIERE.PA_MEASURECALC.WHERECLAUSE](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."whereclause"` |
| `DATECOLUMN` | `varchar` |  | not_null | [ADEMPIERE.PA_MEASURECALC.DATECOLUMN](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."datecolumn"` |
| `ORGCOLUMN` | `varchar` |  | not_null | [ADEMPIERE.PA_MEASURECALC.ORGCOLUMN](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."orgcolumn"` |
| `BPARTNERCOLUMN` | `varchar` |  |  | [ADEMPIERE.PA_MEASURECALC.BPARTNERCOLUMN](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."bpartnercolumn"` |
| `PRODUCTCOLUMN` | `varchar` |  |  | [ADEMPIERE.PA_MEASURECALC.PRODUCTCOLUMN](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."productcolumn"` |
| `AD_TABLE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.PA_MEASURECALC.AD_TABLE_ID](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."ad_table_id"` |
| `KEYCOLUMN` | `varchar` |  | not_null | [ADEMPIERE.PA_MEASURECALC.KEYCOLUMN](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."keycolumn"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.PA_MEASURECALC.ENTITYTYPE](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."entitytype"` |
| `PA_MEASURECALC_UU` | `varchar` |  |  | [ADEMPIERE.PA_MEASURECALC.PA_MEASURECALC_UU](../../../source/tables/adempiere.pa_measurecalc.md) | `latest."pa_measurecalc_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `PA_MEASURECALC_ID` | unique | primary-key | the source's primary key | — |
| `PA_MEASURECALC_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `SELECTCLAUSE` | not_null | not-null | the source column is NOT NULL | — |
| `WHERECLAUSE` | not_null | not-null | the source column is NOT NULL | — |
| `DATECOLUMN` | not_null | not-null | the source column is NOT NULL | — |
| `ORGCOLUMN` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_PAMEASURECALC | — |
| `KEYCOLUMN` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_PAMEASURECALC | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_MEASURECALC') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_MEASURECALC') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_MEASURECALC_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_MEASURECALC_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "SELECTCLAUSE",
    "WHERECLAUSE",
    "DATECOLUMN",
    "ORGCOLUMN",
    "BPARTNERCOLUMN",
    "PRODUCTCOLUMN",
    "AD_TABLE_ID",
    "KEYCOLUMN",
    "ENTITYTYPE",
    "PA_MEASURECALC_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
