---
title: "ADEMPIERE__R_REQUESTPROCESSOR"
order: 1000
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.949d9a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__R_REQUESTPROCESSOR

|  |  |
|---|---|
| Source | [ADEMPIERE.R_REQUESTPROCESSOR](../../../source/tables/adempiere.r_requestprocessor.md) |
| Bronze | `bronze_idem_ADEMPIERE.R_REQUESTPROCESSOR` |
| Relation | `silver_ADEMPIERE.R_REQUESTPROCESSOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__R_REQUESTPROCESSOR.sql` |
| Materialized | table |
| Key | R_REQUESTPROCESSOR_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `R_REQUESTPROCESSOR_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.R_REQUESTPROCESSOR.R_REQUESTPROCESSOR_ID](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."r_requestprocessor_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.AD_CLIENT_ID](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.AD_ORG_ID](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.ISACTIVE](../../../source/tables/adempiere.r_requestprocessor.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.CREATED](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.CREATEDBY](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.UPDATED](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.UPDATEDBY](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.NAME](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.R_REQUESTPROCESSOR.DESCRIPTION](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."description"` |
| `FREQUENCY` | `bigint` |  |  | [ADEMPIERE.R_REQUESTPROCESSOR.FREQUENCY](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."frequency"` |
| `FREQUENCYTYPE` | `varchar` |  |  | [ADEMPIERE.R_REQUESTPROCESSOR.FREQUENCYTYPE](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."frequencytype"` |
| `DATELASTRUN` | `timestamp(6)` |  |  | [ADEMPIERE.R_REQUESTPROCESSOR.DATELASTRUN](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."datelastrun"` |
| `DATENEXTRUN` | `timestamp(6)` |  |  | [ADEMPIERE.R_REQUESTPROCESSOR.DATENEXTRUN](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."datenextrun"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.R_REQUESTPROCESSOR.PROCESSING](../../../source/tables/adempiere.r_requestprocessor.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `OVERDUEALERTDAYS` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.OVERDUEALERTDAYS](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."overduealertdays"` |
| `OVERDUEASSIGNDAYS` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.OVERDUEASSIGNDAYS](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."overdueassigndays"` |
| `SUPERVISOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.R_REQUESTPROCESSOR.SUPERVISOR_ID](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."supervisor_id"` |
| `KEEPLOGDAYS` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.KEEPLOGDAYS](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."keeplogdays"` |
| `REMINDDAYS` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.REMINDDAYS](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."reminddays"` |
| `INACTIVITYALERTDAYS` | `bigint` |  | not_null | [ADEMPIERE.R_REQUESTPROCESSOR.INACTIVITYALERTDAYS](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."inactivityalertdays"` |
| `R_REQUESTTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | [ADEMPIERE.R_REQUESTPROCESSOR.R_REQUESTTYPE_ID](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."r_requesttype_id"` |
| `R_REQUESTPROCESSOR_UU` | `varchar` |  |  | [ADEMPIERE.R_REQUESTPROCESSOR.R_REQUESTPROCESSOR_UU](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."r_requestprocessor_uu"` |
| `AD_SCHEDULE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID" | [ADEMPIERE.R_REQUESTPROCESSOR.AD_SCHEDULE_ID](../../../source/tables/adempiere.r_requestprocessor.md) | `latest."ad_schedule_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `R_REQUESTPROCESSOR_ID` | unique | primary-key | the source's primary key | — |
| `R_REQUESTPROCESSOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `OVERDUEALERTDAYS` | not_null | not-null | the source column is NOT NULL | — |
| `OVERDUEASSIGNDAYS` | not_null | not-null | the source column is NOT NULL | — |
| `SUPERVISOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `SUPERVISOR_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_RREQUESTPROCESSOR | — |
| `KEEPLOGDAYS` | not_null | not-null | the source column is NOT NULL | — |
| `REMINDDAYS` | not_null | not-null | the source column is NOT NULL | — |
| `INACTIVITYALERTDAYS` | not_null | not-null | the source column is NOT NULL | — |
| `R_REQUESTTYPE_ID` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | foreign-key | foreign key RREQUESTTYPE_RREQUESTPROCESSOR | — |
| `AD_SCHEDULE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_SCHEDULE_ID` | relationships → ADEMPIERE__AD_SCHEDULE."AD_SCHEDULE_ID" | foreign-key | foreign key ADSCHEDULE_RREQUESTPROCESSOR | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='R_REQUESTPROCESSOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'R_REQUESTPROCESSOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "R_REQUESTPROCESSOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "R_REQUESTPROCESSOR_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "FREQUENCY",
    "FREQUENCYTYPE",
    "DATELASTRUN",
    "DATENEXTRUN",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "OVERDUEALERTDAYS",
    "OVERDUEASSIGNDAYS",
    "SUPERVISOR_ID",
    "KEEPLOGDAYS",
    "REMINDDAYS",
    "INACTIVITYALERTDAYS",
    "R_REQUESTTYPE_ID",
    "R_REQUESTPROCESSOR_UU",
    "AD_SCHEDULE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
