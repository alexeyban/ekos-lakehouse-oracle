---
title: "ADEMPIERE__AD_USERBPACCESS"
order: 396
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.d5f7b4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_USERBPACCESS

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERBPACCESS](../../../source/tables/adempiere.ad_userbpaccess.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERBPACCESS` |
| Relation | `silver_ADEMPIERE.AD_USERBPACCESS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERBPACCESS.sql` |
| Materialized | table |
| Key | AD_USERBPACCESS_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_USERBPACCESS_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_USERBPACCESS.AD_USERBPACCESS_ID](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."ad_userbpaccess_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_USERBPACCESS.AD_CLIENT_ID](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_USERBPACCESS.AD_ORG_ID](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_USERBPACCESS.ISACTIVE](../../../source/tables/adempiere.ad_userbpaccess.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_USERBPACCESS.CREATED](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_USERBPACCESS.CREATEDBY](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_USERBPACCESS.UPDATED](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_USERBPACCESS.UPDATEDBY](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."updatedby"` |
| `AD_USER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERBPACCESS.AD_USER_ID](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."ad_user_id"` |
| `BPACCESSTYPE` | `varchar` |  | not_null, accepted_values ['A', 'B', 'R'] | [ADEMPIERE.AD_USERBPACCESS.BPACCESSTYPE](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."bpaccesstype"` |
| `R_REQUESTTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | [ADEMPIERE.AD_USERBPACCESS.R_REQUESTTYPE_ID](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."r_requesttype_id"` |
| `DOCBASETYPE` | `varchar` |  | accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO'] | [ADEMPIERE.AD_USERBPACCESS.DOCBASETYPE](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."docbasetype"` |
| `AD_USERBPACCESS_UU` | `varchar` |  |  | [ADEMPIERE.AD_USERBPACCESS.AD_USERBPACCESS_UU](../../../source/tables/adempiere.ad_userbpaccess.md) | `latest."ad_userbpaccess_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_USERBPACCESS_ID` | unique | primary-key | the source's primary key | — |
| `AD_USERBPACCESS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADUSERBPACCESS | — |
| `BPACCESSTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `BPACCESSTYPE` | accepted_values ['A', 'B', 'R'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `R_REQUESTTYPE_ID` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | foreign-key | foreign key RREQUESTTYPE_ADUSERBPACCESS | — |
| `DOCBASETYPE` | accepted_values ['APC', 'API', 'APP', 'ARC', 'ARF', 'ARI', 'ARR', 'CMA', 'CMB', 'CMC', 'DOO', 'FAA', 'FAD', 'FDP', 'GLD', 'GLJ', 'HRP', 'MCC', 'MMI', 'MMM', 'MMP', 'MMR', 'MMS', 'MOF', 'MOP', 'MQO', 'MXI', 'MXP', 'PJI', 'POO', 'POR', 'SOO'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERBPACCESS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERBPACCESS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERBPACCESS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERBPACCESS_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_USER_ID",
    "BPACCESSTYPE",
    "R_REQUESTTYPE_ID",
    "DOCBASETYPE",
    "AD_USERBPACCESS_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
