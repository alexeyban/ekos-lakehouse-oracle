---
title: "ADEMPIERE__C_REVENUERECOG_SERVICE"
order: 696
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.01d06b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_REVENUERECOG_SERVICE

The silver table `silver_ADEMPIERE.C_REVENUERECOG_SERVICE` holds the source table `ADEMPIERE.C_REVENUERECOG_SERVICE` cleaned and typed for use: 13 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_REVENUERECOG_SERVICE](../../../source/data-model/c/c_revenuerecog_service.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_REVENUERECOG_SERVICE` |
| Relation | `silver_ADEMPIERE.C_REVENUERECOG_SERVICE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_REVENUERECOG_SERVICE.sql` |
| Materialized | table |
| Key | C_REVENUERECOG_SERVICE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_REVENUERECOG_SERVICE.AD_CLIENT_ID](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_REVENUERECOG_SERVICE.AD_ORG_ID](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_REVENUERECOG_SERVICE.CREATED](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_REVENUERECOG_SERVICE.CREATEDBY](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."createdby"` |
| `C_REVENUERECOGNITION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID" | [ADEMPIERE.C_REVENUERECOG_SERVICE.C_REVENUERECOGNITION_ID](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."c_revenuerecognition_id"` |
| `C_REVENUERECOG_SERVICE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_REVENUERECOG_SERVICE.C_REVENUERECOG_SERVICE_ID](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."c_revenuerecog_service_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_REVENUERECOG_SERVICE.DESCRIPTION](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."description"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_REVENUERECOG_SERVICE.ISACTIVE](../../../source/data-model/c/c_revenuerecog_service.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LINE` | `bigint` |  | [ADEMPIERE.C_REVENUERECOG_SERVICE.LINE](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."line"` |
| `PERCENT` | `decimal(38,10)` |  | [ADEMPIERE.C_REVENUERECOG_SERVICE.PERCENT](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."percent"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_REVENUERECOG_SERVICE.UPDATED](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_REVENUERECOG_SERVICE.UPDATEDBY](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."updatedby"` |
| `C_REVENUERECOG_SERVICE_UU` | `varchar` |  | [ADEMPIERE.C_REVENUERECOG_SERVICE.C_REVENUERECOG_SERVICE_UU](../../../source/data-model/c/c_revenuerecog_service.md) | `latest."c_revenuerecog_service_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CREVENUERECOGSERVICE |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CREVENUERECOGSERVICE |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_CREVENUERECOGSERVICE |
| `C_REVENUERECOGNITION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_REVENUERECOGNITION_ID` | relationships → ADEMPIERE__C_REVENUERECOGNITION."C_REVENUERECOGNITION_ID" | foreign-key | foreign key CREVENUERECOGNITION_CREVENUERE |
| `C_REVENUERECOG_SERVICE_ID` | unique | primary-key | the source's primary key |
| `C_REVENUERECOG_SERVICE_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_CREVENUERECOGSERVICE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_REVENUERECOG_SERVICE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_REVENUERECOG_SERVICE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_REVENUERECOG_SERVICE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "C_REVENUERECOGNITION_ID",
    "C_REVENUERECOG_SERVICE_ID",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "LINE",
    "PERCENT",
    "UPDATED",
    "UPDATEDBY",
    "C_REVENUERECOG_SERVICE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
