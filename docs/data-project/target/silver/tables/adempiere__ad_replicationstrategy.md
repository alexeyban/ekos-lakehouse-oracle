---
title: "ADEMPIERE__AD_REPLICATIONSTRATEGY"
order: 336
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.7601ed
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_REPLICATIONSTRATEGY

The silver table `silver_ADEMPIERE.AD_REPLICATIONSTRATEGY` holds the source table `ADEMPIERE.AD_REPLICATIONSTRATEGY` cleaned and typed for use: 15 column(s) checked by 13 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_REPLICATIONSTRATEGY](../../../source/data-model/ad/ad_replicationstrategy.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_REPLICATIONSTRATEGY` |
| Relation | `silver_ADEMPIERE.AD_REPLICATIONSTRATEGY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_REPLICATIONSTRATEGY.sql` |
| Materialized | table |
| Key | AD_REPLICATIONSTRATEGY_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_REPLICATIONSTRATEGY_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_REPLICATIONSTRATEGY.AD_REPLICATIONSTRATEGY_ID](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."ad_replicationstrategy_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONSTRATEGY.AD_CLIENT_ID](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONSTRATEGY.AD_ORG_ID](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_REPLICATIONSTRATEGY.ISACTIVE](../../../source/data-model/ad/ad_replicationstrategy.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REPLICATIONSTRATEGY.CREATED](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONSTRATEGY.CREATEDBY](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REPLICATIONSTRATEGY.UPDATED](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REPLICATIONSTRATEGY.UPDATEDBY](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_REPLICATIONSTRATEGY.NAME](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_REPLICATIONSTRATEGY.DESCRIPTION](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_REPLICATIONSTRATEGY.HELP](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."help"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_REPLICATIONSTRATEGY.ENTITYTYPE](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."entitytype"` |
| `EXP_PROCESSOR_ID` | `bigint` | relationships → ADEMPIERE__EXP_PROCESSOR."EXP_PROCESSOR_ID" | [ADEMPIERE.AD_REPLICATIONSTRATEGY.EXP_PROCESSOR_ID](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."exp_processor_id"` |
| `VALUE` | `varchar` |  | [ADEMPIERE.AD_REPLICATIONSTRATEGY.VALUE](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."value"` |
| `AD_REPLICATIONSTRATEGY_UU` | `varchar` |  | [ADEMPIERE.AD_REPLICATIONSTRATEGY.AD_REPLICATIONSTRATEGY_UU](../../../source/data-model/ad/ad_replicationstrategy.md) | `latest."ad_replicationstrategy_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_REPLICATIONSTRATEGY_ID` | unique | primary-key | the source's primary key |
| `AD_REPLICATIONSTRATEGY_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADREPLICATIONSTRATEGY |
| `EXP_PROCESSOR_ID` | relationships → ADEMPIERE__EXP_PROCESSOR."EXP_PROCESSOR_ID" | foreign-key | foreign key EXPPROCESSOR_ADREPLICATIONSTRA |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_REPLICATIONSTRATEGY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_REPLICATIONSTRATEGY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_REPLICATIONSTRATEGY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_REPLICATIONSTRATEGY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "ENTITYTYPE",
    "EXP_PROCESSOR_ID",
    "VALUE",
    "AD_REPLICATIONSTRATEGY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
