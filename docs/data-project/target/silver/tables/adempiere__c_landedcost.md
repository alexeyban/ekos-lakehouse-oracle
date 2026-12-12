---
title: "ADEMPIERE__C_LANDEDCOST"
order: 646
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.f659d4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_LANDEDCOST

The silver table `silver_ADEMPIERE.C_LANDEDCOST` holds the source table `ADEMPIERE.C_LANDEDCOST` cleaned and typed for use: 16 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_LANDEDCOST](../../../source/data-model/c/c_landedcost.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_LANDEDCOST` |
| Relation | `silver_ADEMPIERE.C_LANDEDCOST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_LANDEDCOST.sql` |
| Materialized | table |
| Key | C_LANDEDCOST_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_LANDEDCOST_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_LANDEDCOST.C_LANDEDCOST_ID](../../../source/data-model/c/c_landedcost.md) | `latest."c_landedcost_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_LANDEDCOST.AD_CLIENT_ID](../../../source/data-model/c/c_landedcost.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_LANDEDCOST.AD_ORG_ID](../../../source/data-model/c/c_landedcost.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_LANDEDCOST.CREATED](../../../source/data-model/c/c_landedcost.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_LANDEDCOST.CREATEDBY](../../../source/data-model/c/c_landedcost.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_LANDEDCOST.UPDATED](../../../source/data-model/c/c_landedcost.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_LANDEDCOST.UPDATEDBY](../../../source/data-model/c/c_landedcost.md) | `latest."updatedby"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_LANDEDCOST.DESCRIPTION](../../../source/data-model/c/c_landedcost.md) | `latest."description"` |
| `C_INVOICELINE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.C_LANDEDCOST.C_INVOICELINE_ID](../../../source/data-model/c/c_landedcost.md) | `latest."c_invoiceline_id"` |
| `M_COSTELEMENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | [ADEMPIERE.C_LANDEDCOST.M_COSTELEMENT_ID](../../../source/data-model/c/c_landedcost.md) | `latest."m_costelement_id"` |
| `M_INOUTLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.C_LANDEDCOST.M_INOUTLINE_ID](../../../source/data-model/c/c_landedcost.md) | `latest."m_inoutline_id"` |
| `M_INOUT_ID` | `bigint` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | [ADEMPIERE.C_LANDEDCOST.M_INOUT_ID](../../../source/data-model/c/c_landedcost.md) | `latest."m_inout_id"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_LANDEDCOST.M_PRODUCT_ID](../../../source/data-model/c/c_landedcost.md) | `latest."m_product_id"` |
| `LANDEDCOSTDISTRIBUTION` | `varchar` | not_null, accepted values `C` Costs, `L` Line, `Q` Quantity, `V` Volume, `W` Weight | [ADEMPIERE.C_LANDEDCOST.LANDEDCOSTDISTRIBUTION](../../../source/data-model/c/c_landedcost.md) | `latest."landedcostdistribution"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_LANDEDCOST.PROCESSING](../../../source/data-model/c/c_landedcost.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_LANDEDCOST_UU` | `varchar` |  | [ADEMPIERE.C_LANDEDCOST.C_LANDEDCOST_UU](../../../source/data-model/c/c_landedcost.md) | `latest."c_landedcost_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_LANDEDCOST_ID` | unique | primary-key | the source's primary key |
| `C_LANDEDCOST_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICELINE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_CLANDEDCOST |
| `M_COSTELEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_COSTELEMENT_ID` | relationships → ADEMPIERE__M_COSTELEMENT."M_COSTELEMENT_ID" | foreign-key | foreign key CCOSTELEMENT_CLANDEDCOST |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_CLANDEDCOST |
| `M_INOUT_ID` | relationships → ADEMPIERE__M_INOUT."M_INOUT_ID" | foreign-key | foreign key MINOUT_CLANDEDCOST |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CLANDEDCOST |
| `LANDEDCOSTDISTRIBUTION` | not_null | not-null | the source column is NOT NULL |
| `LANDEDCOSTDISTRIBUTION` | accepted values `C` Costs, `L` Line, `Q` Quantity, `V` Volume, `W` Weight | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_LANDEDCOST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_LANDEDCOST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_LANDEDCOST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_LANDEDCOST_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DESCRIPTION",
    "C_INVOICELINE_ID",
    "M_COSTELEMENT_ID",
    "M_INOUTLINE_ID",
    "M_INOUT_ID",
    "M_PRODUCT_ID",
    "LANDEDCOSTDISTRIBUTION",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "C_LANDEDCOST_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
