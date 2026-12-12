---
title: "ADEMPIERE__C_ORDERLANDEDCOST"
order: 653
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.bbdc0d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_ORDERLANDEDCOST

The silver table `silver_ADEMPIERE.C_ORDERLANDEDCOST` holds the source table `ADEMPIERE.C_ORDERLANDEDCOST` cleaned and typed for use: 15 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ORDERLANDEDCOST](../../../source/data-model/c/c_orderlandedcost.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ORDERLANDEDCOST` |
| Relation | `silver_ADEMPIERE.C_ORDERLANDEDCOST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ORDERLANDEDCOST.sql` |
| Materialized | table |
| Key | C_ORDERLANDEDCOST_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_ORDERLANDEDCOST_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_ORDERLANDEDCOST.C_ORDERLANDEDCOST_ID](../../../source/data-model/c/c_orderlandedcost.md) | `latest."c_orderlandedcost_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_ORDERLANDEDCOST.AD_CLIENT_ID](../../../source/data-model/c/c_orderlandedcost.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_ORDERLANDEDCOST.AD_ORG_ID](../../../source/data-model/c/c_orderlandedcost.md) | `latest."ad_org_id"` |
| `C_ORDERLANDEDCOST_UU` | `varchar` |  | [ADEMPIERE.C_ORDERLANDEDCOST.C_ORDERLANDEDCOST_UU](../../../source/data-model/c/c_orderlandedcost.md) | `latest."c_orderlandedcost_uu"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDERLANDEDCOST.CREATED](../../../source/data-model/c/c_orderlandedcost.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ORDERLANDEDCOST.CREATEDBY](../../../source/data-model/c/c_orderlandedcost.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_ORDERLANDEDCOST.DESCRIPTION](../../../source/data-model/c/c_orderlandedcost.md) | `latest."description"` |
| `LANDEDCOSTDISTRIBUTION` | `varchar` | not_null, accepted values `C` Costs, `L` Line, `Q` Quantity, `V` Volume, `W` Weight | [ADEMPIERE.C_ORDERLANDEDCOST.LANDEDCOSTDISTRIBUTION](../../../source/data-model/c/c_orderlandedcost.md) | `latest."landedcostdistribution"` |
| `M_COSTELEMENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | [ADEMPIERE.C_ORDERLANDEDCOST.M_COSTELEMENT_ID](../../../source/data-model/c/c_orderlandedcost.md) | `latest."m_costelement_id"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ORDERLANDEDCOST.UPDATED](../../../source/data-model/c/c_orderlandedcost.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_ORDERLANDEDCOST.UPDATEDBY](../../../source/data-model/c/c_orderlandedcost.md) | `latest."updatedby"` |
| `C_ORDER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_ORDERLANDEDCOST.C_ORDER_ID](../../../source/data-model/c/c_orderlandedcost.md) | `latest."c_order_id"` |
| `AMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_ORDERLANDEDCOST.AMT](../../../source/data-model/c/c_orderlandedcost.md) | `latest."amt"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_ORDERLANDEDCOST.ISACTIVE](../../../source/data-model/c/c_orderlandedcost.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_ORDERLANDEDCOST.PROCESSED](../../../source/data-model/c/c_orderlandedcost.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_ORDERLANDEDCOST_ID` | unique | primary-key | the source's primary key |
| `C_ORDERLANDEDCOST_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `LANDEDCOSTDISTRIBUTION` | not_null | not-null | the source column is NOT NULL |
| `LANDEDCOSTDISTRIBUTION` | accepted values `C` Costs, `L` Line, `Q` Quantity, `V` Volume, `W` Weight | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_COSTELEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_COSTELEMENT_ID` | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | foreign-key | foreign key MCOSTELEMENT_CORDERLANDEDCOST |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_ORDER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CORDERLANDEDCOST |
| `AMT` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ORDERLANDEDCOST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ORDERLANDEDCOST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ORDERLANDEDCOST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_ORDERLANDEDCOST_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_ORDERLANDEDCOST_UU",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "LANDEDCOSTDISTRIBUTION",
    "M_COSTELEMENT_ID",
    "UPDATED",
    "UPDATEDBY",
    "C_ORDER_ID",
    "AMT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
