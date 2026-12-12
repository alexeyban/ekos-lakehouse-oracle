---
title: "ADEMPIERE__AD_ALERTRULE"
order: 203
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.98f599
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_ALERTRULE

The silver table `silver_ADEMPIERE.AD_ALERTRULE` holds the source table `ADEMPIERE.AD_ALERTRULE` cleaned and typed for use: 20 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ALERTRULE](../../../source/data-model/ad/ad_alertrule.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ALERTRULE` |
| Relation | `silver_ADEMPIERE.AD_ALERTRULE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ALERTRULE.sql` |
| Materialized | table |
| Key | AD_ALERTRULE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_ALERTRULE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_ALERTRULE.AD_ALERTRULE_ID](../../../source/data-model/ad/ad_alertrule.md) | `latest."ad_alertrule_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_ALERTRULE.AD_CLIENT_ID](../../../source/data-model/ad/ad_alertrule.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_ALERTRULE.AD_ORG_ID](../../../source/data-model/ad/ad_alertrule.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_ALERTRULE.ISACTIVE](../../../source/data-model/ad/ad_alertrule.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ALERTRULE.CREATED](../../../source/data-model/ad/ad_alertrule.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ALERTRULE.CREATEDBY](../../../source/data-model/ad/ad_alertrule.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ALERTRULE.UPDATED](../../../source/data-model/ad/ad_alertrule.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ALERTRULE.UPDATEDBY](../../../source/data-model/ad/ad_alertrule.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_ALERTRULE.NAME](../../../source/data-model/ad/ad_alertrule.md) | `latest."name"` |
| `AD_ALERT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ALERT."AD_ALERT_ID" | [ADEMPIERE.AD_ALERTRULE.AD_ALERT_ID](../../../source/data-model/ad/ad_alertrule.md) | `latest."ad_alert_id"` |
| `SELECTCLAUSE` | `varchar` | not_null | [ADEMPIERE.AD_ALERTRULE.SELECTCLAUSE](../../../source/data-model/ad/ad_alertrule.md) | `latest."selectclause"` |
| `FROMCLAUSE` | `varchar` | not_null | [ADEMPIERE.AD_ALERTRULE.FROMCLAUSE](../../../source/data-model/ad/ad_alertrule.md) | `latest."fromclause"` |
| `WHERECLAUSE` | `varchar` |  | [ADEMPIERE.AD_ALERTRULE.WHERECLAUSE](../../../source/data-model/ad/ad_alertrule.md) | `latest."whereclause"` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_ALERTRULE.AD_TABLE_ID](../../../source/data-model/ad/ad_alertrule.md) | `latest."ad_table_id"` |
| `PREPROCESSING` | `varchar` |  | [ADEMPIERE.AD_ALERTRULE.PREPROCESSING](../../../source/data-model/ad/ad_alertrule.md) | `latest."preprocessing"` |
| `POSTPROCESSING` | `varchar` |  | [ADEMPIERE.AD_ALERTRULE.POSTPROCESSING](../../../source/data-model/ad/ad_alertrule.md) | `latest."postprocessing"` |
| `ISVALID` | `boolean` | not_null | [ADEMPIERE.AD_ALERTRULE.ISVALID](../../../source/data-model/ad/ad_alertrule.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ERRORMSG` | `varchar` |  | [ADEMPIERE.AD_ALERTRULE.ERRORMSG](../../../source/data-model/ad/ad_alertrule.md) | `latest."errormsg"` |
| `OTHERCLAUSE` | `varchar` |  | [ADEMPIERE.AD_ALERTRULE.OTHERCLAUSE](../../../source/data-model/ad/ad_alertrule.md) | `latest."otherclause"` |
| `AD_ALERTRULE_UU` | `varchar` |  | [ADEMPIERE.AD_ALERTRULE.AD_ALERTRULE_UU](../../../source/data-model/ad/ad_alertrule.md) | `latest."ad_alertrule_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ALERTRULE_ID` | unique | primary-key | the source's primary key |
| `AD_ALERTRULE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_ALERT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ALERT_ID` | relationships → ADEMPIERE__AD_ALERT."AD_ALERT_ID" | foreign-key | foreign key ADALTERT_ARALERTRULE |
| `SELECTCLAUSE` | not_null | not-null | the source column is NOT NULL |
| `FROMCLAUSE` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADALTERTRULE |
| `ISVALID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ALERTRULE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ALERTRULE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_ALERTRULE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_ALERTRULE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "AD_ALERT_ID",
    "SELECTCLAUSE",
    "FROMCLAUSE",
    "WHERECLAUSE",
    "AD_TABLE_ID",
    "PREPROCESSING",
    "POSTPROCESSING",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    "ERRORMSG",
    "OTHERCLAUSE",
    "AD_ALERTRULE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
