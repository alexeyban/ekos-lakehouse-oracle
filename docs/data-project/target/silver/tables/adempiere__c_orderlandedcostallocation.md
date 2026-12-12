---
title: "ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION"
order: 654
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.352058
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION

The silver table `silver_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION` holds the source table `ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION` cleaned and typed for use: 15 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION](../../../source/data-model/c/c_orderlandedcostallocation.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION` |
| Relation | `silver_ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ORDERLANDEDCOSTALLOCATION.sql` |
| Materialized | table |
| Key | C_ORDERLANDEDCOSTALLOCATION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_ORDERLANDEDCOSTALLOCATION_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.C_ORDERLANDEDCOSTALLOCATION_ID](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."c_orderlandedcostallocation_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.AD_CLIENT_ID](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.AD_ORG_ID](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."ad_org_id"` |
| `AMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.AMT](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."amt"` |
| `BASE` | `decimal(38,10)` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.BASE](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."base"` |
| `C_ORDERLANDEDCOSTALLOCATION_UU` | `varchar` |  | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.C_ORDERLANDEDCOSTALLOCATION_UU](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."c_orderlandedcostallocation_uu"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.CREATED](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.CREATEDBY](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."createdby"` |
| `QTY` | `decimal(38,10)` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.QTY](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."qty"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.UPDATED](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.UPDATEDBY](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."updatedby"` |
| `C_ORDERLANDEDCOST_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ORDERLANDEDCOST."C_ORDERLANDEDCOST_ID" | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.C_ORDERLANDEDCOST_ID](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."c_orderlandedcost_id"` |
| `C_ORDERLINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.C_ORDERLINE_ID](../../../source/data-model/c/c_orderlandedcostallocation.md) | `latest."c_orderline_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.ISACTIVE](../../../source/data-model/c/c_orderlandedcostallocation.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_ORDERLANDEDCOSTALLOCATION.PROCESSED](../../../source/data-model/c/c_orderlandedcostallocation.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_ORDERLANDEDCOSTALLOCATION_ID` | unique | primary-key | the source's primary key |
| `C_ORDERLANDEDCOSTALLOCATION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AMT` | not_null | not-null | the source column is NOT NULL |
| `BASE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `QTY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_ORDERLANDEDCOST_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ORDERLANDEDCOST_ID` | relationships → ADEMPIERE__C_ORDERLANDEDCOST."C_ORDERLANDEDCOST_ID" | foreign-key | foreign key CORDERLANDEDCOST_CORDERLANDEDC |
| `C_ORDERLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_CORDERLANDEDCOSTALL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ORDERLANDEDCOSTALLOCATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ORDERLANDEDCOSTALLOCATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ORDERLANDEDCOSTALLOCATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_ORDERLANDEDCOSTALLOCATION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AMT",
    "BASE",
    "C_ORDERLANDEDCOSTALLOCATION_UU",
    "CREATED",
    "CREATEDBY",
    "QTY",
    "UPDATED",
    "UPDATEDBY",
    "C_ORDERLANDEDCOST_ID",
    "C_ORDERLINE_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
