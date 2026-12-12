---
title: "ADEMPIERE__DD_NETWORKDISTRIBUTION"
order: 741
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.4b7481
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__DD_NETWORKDISTRIBUTION

The silver table `silver_ADEMPIERE.DD_NETWORKDISTRIBUTION` holds the source table `ADEMPIERE.DD_NETWORKDISTRIBUTION` cleaned and typed for use: 20 column(s) checked by 12 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.DD_NETWORKDISTRIBUTION](../../../source/data-model/dd/dd_networkdistribution.md) |
| Bronze | `bronze_idem_ADEMPIERE.DD_NETWORKDISTRIBUTION` |
| Relation | `silver_ADEMPIERE.DD_NETWORKDISTRIBUTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__DD_NETWORKDISTRIBUTION.sql` |
| Materialized | table |
| Key | DD_NETWORKDISTRIBUTION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.DD_NETWORKDISTRIBUTION.VALIDFROM](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."validfrom"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTION.AD_ORG_ID](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."ad_org_id"` |
| `COPYFROM` | `varchar` |  | [ADEMPIERE.DD_NETWORKDISTRIBUTION.COPYFROM](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."copyfrom"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTION.CREATED](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTION.CREATEDBY](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTION.UPDATED](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTION.UPDATEDBY](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."updatedby"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.DD_NETWORKDISTRIBUTION.VALIDTO](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."validto"` |
| `DD_NETWORKDISTRIBUTION_ID` | `bigint` | unique, not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTION.DD_NETWORKDISTRIBUTION_ID](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."dd_networkdistribution_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTION.AD_CLIENT_ID](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."ad_client_id"` |
| `HELP` | `varchar` |  | [ADEMPIERE.DD_NETWORKDISTRIBUTION.HELP](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."help"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTION.ISACTIVE](../../../source/data-model/dd/dd_networkdistribution.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_CHANGENOTICE_ID` | `bigint` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | [ADEMPIERE.DD_NETWORKDISTRIBUTION.M_CHANGENOTICE_ID](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."m_changenotice_id"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.DD_NETWORKDISTRIBUTION.PROCESSING](../../../source/data-model/dd/dd_networkdistribution.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTION.VALUE](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."value"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.DD_NETWORKDISTRIBUTION.NAME](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."name"` |
| `DOCUMENTNO` | `varchar` |  | [ADEMPIERE.DD_NETWORKDISTRIBUTION.DOCUMENTNO](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."documentno"` |
| `REVISION` | `varchar` |  | [ADEMPIERE.DD_NETWORKDISTRIBUTION.REVISION](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."revision"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.DD_NETWORKDISTRIBUTION.DESCRIPTION](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."description"` |
| `DD_NETWORKDISTRIBUTION_UU` | `varchar` |  | [ADEMPIERE.DD_NETWORKDISTRIBUTION.DD_NETWORKDISTRIBUTION_UU](../../../source/data-model/dd/dd_networkdistribution.md) | `latest."dd_networkdistribution_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `DD_NETWORKDISTRIBUTION_ID` | unique | primary-key | the source's primary key |
| `DD_NETWORKDISTRIBUTION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `M_CHANGENOTICE_ID` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | foreign-key | foreign key MCHANGENOTICE_DDNETWORKDISTRIB |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='DD_NETWORKDISTRIBUTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'DD_NETWORKDISTRIBUTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "DD_NETWORKDISTRIBUTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "VALIDFROM",
    "AD_ORG_ID",
    "COPYFROM",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALIDTO",
    "DD_NETWORKDISTRIBUTION_ID",
    "AD_CLIENT_ID",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "M_CHANGENOTICE_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "VALUE",
    "NAME",
    "DOCUMENTNO",
    "REVISION",
    "DESCRIPTION",
    "DD_NETWORKDISTRIBUTION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
