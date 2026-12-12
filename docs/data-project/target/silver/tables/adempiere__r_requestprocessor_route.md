---
title: "ADEMPIERE__R_REQUESTPROCESSOR_ROUTE"
order: 1001
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.d34005
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__R_REQUESTPROCESSOR_ROUTE

The silver table `silver_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE` holds the source table `ADEMPIERE.R_REQUESTPROCESSOR_ROUTE` cleaned and typed for use: 14 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE](../../../source/data-model/r/r_requestprocessor_route.md) |
| Bronze | `bronze_idem_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE` |
| Relation | `silver_ADEMPIERE.R_REQUESTPROCESSOR_ROUTE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__R_REQUESTPROCESSOR_ROUTE.sql` |
| Materialized | table |
| Key | R_REQUESTPROCESSOR_ROUTE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `R_REQUESTPROCESSOR_ROUTE_ID` | `bigint` | unique, not_null | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.R_REQUESTPROCESSOR_ROUTE_ID](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."r_requestprocessor_route_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.AD_CLIENT_ID](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.AD_ORG_ID](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.ISACTIVE](../../../source/data-model/r/r_requestprocessor_route.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.CREATED](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.CREATEDBY](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.UPDATED](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.UPDATEDBY](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."updatedby"` |
| `R_REQUESTPROCESSOR_ID` | `bigint` | not_null, relationships → ADEMPIERE__R_REQUESTPROCESSOR."R_REQUESTPROCESSOR_ID" | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.R_REQUESTPROCESSOR_ID](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."r_requestprocessor_id"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.SEQNO](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."seqno"` |
| `KEYWORD` | `varchar` |  | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.KEYWORD](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."keyword"` |
| `AD_USER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.AD_USER_ID](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."ad_user_id"` |
| `R_REQUESTTYPE_ID` | `bigint` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.R_REQUESTTYPE_ID](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."r_requesttype_id"` |
| `R_REQUESTPROCESSOR_ROUTE_UU` | `varchar` |  | [ADEMPIERE.R_REQUESTPROCESSOR_ROUTE.R_REQUESTPROCESSOR_ROUTE_UU](../../../source/data-model/r/r_requestprocessor_route.md) | `latest."r_requestprocessor_route_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `R_REQUESTPROCESSOR_ROUTE_ID` | unique | primary-key | the source's primary key |
| `R_REQUESTPROCESSOR_ROUTE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `R_REQUESTPROCESSOR_ID` | not_null | not-null | the source column is NOT NULL |
| `R_REQUESTPROCESSOR_ID` | relationships → ADEMPIERE__R_REQUESTPROCESSOR."R_REQUESTPROCESSOR_ID" | foreign-key | foreign key RREQUESTPROCESSOR_ROUTE |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_RREQUESTPROCESSORROUTE |
| `R_REQUESTTYPE_ID` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | foreign-key | foreign key RREQUESTTYPE_RPROCESSORRULE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='R_REQUESTPROCESSOR_ROUTE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'R_REQUESTPROCESSOR_ROUTE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "R_REQUESTPROCESSOR_ROUTE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "R_REQUESTPROCESSOR_ROUTE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "R_REQUESTPROCESSOR_ID",
    "SEQNO",
    "KEYWORD",
    "AD_USER_ID",
    "R_REQUESTTYPE_ID",
    "R_REQUESTPROCESSOR_ROUTE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
