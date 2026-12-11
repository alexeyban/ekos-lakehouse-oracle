---
title: "ADEMPIERE__R_STATUS"
order: 1008
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.f44069
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__R_STATUS

|  |  |
|---|---|
| Source | [ADEMPIERE.R_STATUS](../../../source/tables/adempiere.r_status.md) |
| Bronze | `bronze_idem_ADEMPIERE.R_STATUS` |
| Relation | `silver_ADEMPIERE.R_STATUS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__R_STATUS.sql` |
| Materialized | table |
| Key | R_STATUS_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `R_STATUS_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.R_STATUS.R_STATUS_ID](../../../source/tables/adempiere.r_status.md) | `bronze."r_status_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.R_STATUS.AD_CLIENT_ID](../../../source/tables/adempiere.r_status.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.R_STATUS.AD_ORG_ID](../../../source/tables/adempiere.r_status.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.R_STATUS.ISACTIVE](../../../source/tables/adempiere.r_status.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.R_STATUS.CREATED](../../../source/tables/adempiere.r_status.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.R_STATUS.CREATEDBY](../../../source/tables/adempiere.r_status.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.R_STATUS.UPDATED](../../../source/tables/adempiere.r_status.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.R_STATUS.UPDATEDBY](../../../source/tables/adempiere.r_status.md) | `bronze."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.R_STATUS.NAME](../../../source/tables/adempiere.r_status.md) | `bronze."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.R_STATUS.DESCRIPTION](../../../source/tables/adempiere.r_status.md) | `bronze."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.R_STATUS.HELP](../../../source/tables/adempiere.r_status.md) | `bronze."help"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.R_STATUS.ISDEFAULT](../../../source/tables/adempiere.r_status.md) | `CASE bronze."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISOPEN` | `boolean` |  | not_null | [ADEMPIERE.R_STATUS.ISOPEN](../../../source/tables/adempiere.r_status.md) | `CASE bronze."isopen" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCLOSED` | `boolean` |  | not_null | [ADEMPIERE.R_STATUS.ISCLOSED](../../../source/tables/adempiere.r_status.md) | `CASE bronze."isclosed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.R_STATUS.VALUE](../../../source/tables/adempiere.r_status.md) | `bronze."value"` |
| `NEXT_STATUS_ID` | `bigint` |  | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID" | [ADEMPIERE.R_STATUS.NEXT_STATUS_ID](../../../source/tables/adempiere.r_status.md) | `bronze."next_status_id"` |
| `UPDATE_STATUS_ID` | `bigint` |  | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID" | [ADEMPIERE.R_STATUS.UPDATE_STATUS_ID](../../../source/tables/adempiere.r_status.md) | `bronze."update_status_id"` |
| `TIMEOUTDAYS` | `bigint` |  |  | [ADEMPIERE.R_STATUS.TIMEOUTDAYS](../../../source/tables/adempiere.r_status.md) | `bronze."timeoutdays"` |
| `ISWEBCANUPDATE` | `boolean` |  | not_null | [ADEMPIERE.R_STATUS.ISWEBCANUPDATE](../../../source/tables/adempiere.r_status.md) | `CASE bronze."iswebcanupdate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISFINALCLOSE` | `boolean` |  | not_null | [ADEMPIERE.R_STATUS.ISFINALCLOSE](../../../source/tables/adempiere.r_status.md) | `CASE bronze."isfinalclose" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.R_STATUS.SEQNO](../../../source/tables/adempiere.r_status.md) | `bronze."seqno"` |
| `R_STATUSCATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID" | [ADEMPIERE.R_STATUS.R_STATUSCATEGORY_ID](../../../source/tables/adempiere.r_status.md) | `bronze."r_statuscategory_id"` |
| `R_STATUS_UU` | `varchar` |  |  | [ADEMPIERE.R_STATUS.R_STATUS_UU](../../../source/tables/adempiere.r_status.md) | `bronze."r_status_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `R_STATUS_ID` | unique | primary-key | the source's primary key | — |
| `R_STATUS_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `ISOPEN` | not_null | not-null | the source column is NOT NULL | — |
| `ISCLOSED` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NEXT_STATUS_ID` | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID" | foreign-key | foreign key NEXTSTATUS_RSTATUS | — |
| `UPDATE_STATUS_ID` | relationships → ADEMPIERE__R_STATUS."R_STATUS_ID" | foreign-key | foreign key UPDATESTATUS_RSTATUS | — |
| `ISWEBCANUPDATE` | not_null | not-null | the source column is NOT NULL | — |
| `ISFINALCLOSE` | not_null | not-null | the source column is NOT NULL | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `R_STATUSCATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `R_STATUSCATEGORY_ID` | relationships → ADEMPIERE__R_STATUSCATEGORY."R_STATUSCATEGORY_ID" | foreign-key | foreign key RSTATUSCATEGORY_RSTATUS | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='R_STATUS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'R_STATUS') }}
)

select
    "R_STATUS_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    case "ISOPEN" when 'Y' then true when 'N' then false end as "ISOPEN",
    case "ISCLOSED" when 'Y' then true when 'N' then false end as "ISCLOSED",
    "VALUE",
    "NEXT_STATUS_ID",
    "UPDATE_STATUS_ID",
    "TIMEOUTDAYS",
    case "ISWEBCANUPDATE" when 'Y' then true when 'N' then false end as "ISWEBCANUPDATE",
    case "ISFINALCLOSE" when 'Y' then true when 'N' then false end as "ISFINALCLOSE",
    "SEQNO",
    "R_STATUSCATEGORY_ID",
    "R_STATUS_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
