---
title: "ADEMPIERE__C_RFQRESPONSELINE"
order: 701
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.ea8af4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_RFQRESPONSELINE

The silver table `silver_ADEMPIERE.C_RFQRESPONSELINE` holds the source table `ADEMPIERE.C_RFQRESPONSELINE` cleaned and typed for use: 18 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_RFQRESPONSELINE](../../../source/data-model/c/c_rfqresponseline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_RFQRESPONSELINE` |
| Relation | `silver_ADEMPIERE.C_RFQRESPONSELINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_RFQRESPONSELINE.sql` |
| Materialized | table |
| Key | C_RFQRESPONSELINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_RFQRESPONSELINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_RFQRESPONSELINE.C_RFQRESPONSELINE_ID](../../../source/data-model/c/c_rfqresponseline.md) | `latest."c_rfqresponseline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_RFQRESPONSELINE.AD_CLIENT_ID](../../../source/data-model/c/c_rfqresponseline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_RFQRESPONSELINE.AD_ORG_ID](../../../source/data-model/c/c_rfqresponseline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_RFQRESPONSELINE.ISACTIVE](../../../source/data-model/c/c_rfqresponseline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_RFQRESPONSELINE.CREATED](../../../source/data-model/c/c_rfqresponseline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_RFQRESPONSELINE.CREATEDBY](../../../source/data-model/c/c_rfqresponseline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_RFQRESPONSELINE.UPDATED](../../../source/data-model/c/c_rfqresponseline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_RFQRESPONSELINE.UPDATEDBY](../../../source/data-model/c/c_rfqresponseline.md) | `latest."updatedby"` |
| `C_RFQLINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_RFQLINE."C_RFQLINE_ID" | [ADEMPIERE.C_RFQRESPONSELINE.C_RFQLINE_ID](../../../source/data-model/c/c_rfqresponseline.md) | `latest."c_rfqline_id"` |
| `C_RFQRESPONSE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_RFQRESPONSE."C_RFQRESPONSE_ID" | [ADEMPIERE.C_RFQRESPONSELINE.C_RFQRESPONSE_ID](../../../source/data-model/c/c_rfqresponseline.md) | `latest."c_rfqresponse_id"` |
| `ISSELFSERVICE` | `boolean` | not_null | [ADEMPIERE.C_RFQRESPONSELINE.ISSELFSERVICE](../../../source/data-model/c/c_rfqresponseline.md) | `CASE latest."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELECTEDWINNER` | `boolean` | not_null | [ADEMPIERE.C_RFQRESPONSELINE.ISSELECTEDWINNER](../../../source/data-model/c/c_rfqresponseline.md) | `CASE latest."isselectedwinner" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_RFQRESPONSELINE.DESCRIPTION](../../../source/data-model/c/c_rfqresponseline.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.C_RFQRESPONSELINE.HELP](../../../source/data-model/c/c_rfqresponseline.md) | `latest."help"` |
| `DATEWORKSTART` | `timestamp(6)` |  | [ADEMPIERE.C_RFQRESPONSELINE.DATEWORKSTART](../../../source/data-model/c/c_rfqresponseline.md) | `latest."dateworkstart"` |
| `DELIVERYDAYS` | `bigint` |  | [ADEMPIERE.C_RFQRESPONSELINE.DELIVERYDAYS](../../../source/data-model/c/c_rfqresponseline.md) | `latest."deliverydays"` |
| `DATEWORKCOMPLETE` | `timestamp(6)` |  | [ADEMPIERE.C_RFQRESPONSELINE.DATEWORKCOMPLETE](../../../source/data-model/c/c_rfqresponseline.md) | `latest."dateworkcomplete"` |
| `C_RFQRESPONSELINE_UU` | `varchar` |  | [ADEMPIERE.C_RFQRESPONSELINE.C_RFQRESPONSELINE_UU](../../../source/data-model/c/c_rfqresponseline.md) | `latest."c_rfqresponseline_uu"` |

Description is given for 1 of 18 rows only: `ISSELFSERVICE` (Was entered and/or can be edited by user via Self Service).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_RFQRESPONSELINE_ID` | unique | primary-key | the source's primary key |
| `C_RFQRESPONSELINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_RFQLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_RFQLINE_ID` | relationships → ADEMPIERE__C_RFQLINE."C_RFQLINE_ID" | foreign-key | foreign key CRFQLINE_CRFQRESPONSELINE |
| `C_RFQRESPONSE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_RFQRESPONSE_ID` | relationships → ADEMPIERE__C_RFQRESPONSE."C_RFQRESPONSE_ID" | foreign-key | foreign key CRFQRESPONSE_LINE |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL |
| `ISSELECTEDWINNER` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_RFQRESPONSELINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_RFQRESPONSELINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_RFQRESPONSELINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_RFQRESPONSELINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_RFQLINE_ID",
    "C_RFQRESPONSE_ID",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    case "ISSELECTEDWINNER" when 'Y' then true when 'N' then false end as "ISSELECTEDWINNER",
    "DESCRIPTION",
    "HELP",
    "DATEWORKSTART",
    "DELIVERYDAYS",
    "DATEWORKCOMPLETE",
    "C_RFQRESPONSELINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
