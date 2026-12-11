---
title: "ADEMPIERE__C_SERVICELEVEL"
order: 710
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.92fc89
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_SERVICELEVEL

|  |  |
|---|---|
| Source | [ADEMPIERE.C_SERVICELEVEL](../../../source/tables/adempiere.c_servicelevel.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_SERVICELEVEL` |
| Relation | `silver_ADEMPIERE.C_SERVICELEVEL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_SERVICELEVEL.sql` |
| Materialized | table |
| Key | C_SERVICELEVEL_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_SERVICELEVEL_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_SERVICELEVEL.C_SERVICELEVEL_ID](../../../source/tables/adempiere.c_servicelevel.md) | `latest."c_servicelevel_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_SERVICELEVEL.AD_CLIENT_ID](../../../source/tables/adempiere.c_servicelevel.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_SERVICELEVEL.AD_ORG_ID](../../../source/tables/adempiere.c_servicelevel.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_SERVICELEVEL.ISACTIVE](../../../source/tables/adempiere.c_servicelevel.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_SERVICELEVEL.CREATED](../../../source/tables/adempiere.c_servicelevel.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_SERVICELEVEL.CREATEDBY](../../../source/tables/adempiere.c_servicelevel.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_SERVICELEVEL.UPDATED](../../../source/tables/adempiere.c_servicelevel.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_SERVICELEVEL.UPDATEDBY](../../../source/tables/adempiere.c_servicelevel.md) | `latest."updatedby"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_SERVICELEVEL.M_PRODUCT_ID](../../../source/tables/adempiere.c_servicelevel.md) | `latest."m_product_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_SERVICELEVEL.DESCRIPTION](../../../source/tables/adempiere.c_servicelevel.md) | `latest."description"` |
| `SERVICELEVELPROVIDED` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_SERVICELEVEL.SERVICELEVELPROVIDED](../../../source/tables/adempiere.c_servicelevel.md) | `latest."servicelevelprovided"` |
| `SERVICELEVELINVOICED` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_SERVICELEVEL.SERVICELEVELINVOICED](../../../source/tables/adempiere.c_servicelevel.md) | `latest."servicelevelinvoiced"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_SERVICELEVEL.PROCESSING](../../../source/tables/adempiere.c_servicelevel.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  |  | [ADEMPIERE.C_SERVICELEVEL.PROCESSED](../../../source/tables/adempiere.c_servicelevel.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_REVENUERECOGNITION_PLAN_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_REVENUERECOGNITION_PLAN."C_REVENUERECOGNITION_PLAN_ID" | [ADEMPIERE.C_SERVICELEVEL.C_REVENUERECOGNITION_PLAN_ID](../../../source/tables/adempiere.c_servicelevel.md) | `latest."c_revenuerecognition_plan_id"` |
| `C_SERVICELEVEL_UU` | `varchar` |  |  | [ADEMPIERE.C_SERVICELEVEL.C_SERVICELEVEL_UU](../../../source/tables/adempiere.c_servicelevel.md) | `latest."c_servicelevel_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_SERVICELEVEL_ID` | unique | primary-key | the source's primary key | — |
| `C_SERVICELEVEL_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CSERVICELEVEL | — |
| `SERVICELEVELPROVIDED` | not_null | not-null | the source column is NOT NULL | — |
| `SERVICELEVELINVOICED` | not_null | not-null | the source column is NOT NULL | — |
| `C_REVENUERECOGNITION_PLAN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_REVENUERECOGNITION_PLAN_ID` | relationships → ADEMPIERE__C_REVENUERECOGNITION_PLAN."C_REVENUERECOGNITION_PLAN_ID" | foreign-key | foreign key CREVRECPLAN_CSERVICELEVEL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_SERVICELEVEL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_SERVICELEVEL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_SERVICELEVEL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_SERVICELEVEL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_PRODUCT_ID",
    "DESCRIPTION",
    "SERVICELEVELPROVIDED",
    "SERVICELEVELINVOICED",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_REVENUERECOGNITION_PLAN_ID",
    "C_SERVICELEVEL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
