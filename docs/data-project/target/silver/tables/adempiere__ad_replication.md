---
title: "ADEMPIERE__AD_REPLICATION"
order: 334
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.458619
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_REPLICATION

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_REPLICATION](../../../source/tables/adempiere.ad_replication.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_REPLICATION` |
| Relation | `silver_ADEMPIERE.AD_REPLICATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_REPLICATION.sql` |
| Materialized | table |
| Key | AD_REPLICATION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_REPLICATION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_REPLICATION.AD_REPLICATION_ID](../../../source/tables/adempiere.ad_replication.md) | `latest."ad_replication_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_REPLICATION.AD_CLIENT_ID](../../../source/tables/adempiere.ad_replication.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_REPLICATION.AD_ORG_ID](../../../source/tables/adempiere.ad_replication.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_REPLICATION.ISACTIVE](../../../source/tables/adempiere.ad_replication.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_REPLICATION.CREATED](../../../source/tables/adempiere.ad_replication.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_REPLICATION.CREATEDBY](../../../source/tables/adempiere.ad_replication.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_REPLICATION.UPDATED](../../../source/tables/adempiere.ad_replication.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_REPLICATION.UPDATEDBY](../../../source/tables/adempiere.ad_replication.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_REPLICATION.NAME](../../../source/tables/adempiere.ad_replication.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_REPLICATION.DESCRIPTION](../../../source/tables/adempiere.ad_replication.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_REPLICATION.HELP](../../../source/tables/adempiere.ad_replication.md) | `latest."help"` |
| `HOSTADDRESS` | `varchar` |  | not_null | [ADEMPIERE.AD_REPLICATION.HOSTADDRESS](../../../source/tables/adempiere.ad_replication.md) | `latest."hostaddress"` |
| `HOSTPORT` | `bigint` |  | not_null | [ADEMPIERE.AD_REPLICATION.HOSTPORT](../../../source/tables/adempiere.ad_replication.md) | `latest."hostport"` |
| `AD_REPLICATIONSTRATEGY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID" | [ADEMPIERE.AD_REPLICATION.AD_REPLICATIONSTRATEGY_ID](../../../source/tables/adempiere.ad_replication.md) | `latest."ad_replicationstrategy_id"` |
| `ISRMIOVERHTTP` | `boolean` |  | not_null | [ADEMPIERE.AD_REPLICATION.ISRMIOVERHTTP](../../../source/tables/adempiere.ad_replication.md) | `CASE latest."isrmioverhttp" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.AD_REPLICATION.PROCESSING](../../../source/tables/adempiere.ad_replication.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `IDRANGESTART` | `decimal(38,0)` |  |  | [ADEMPIERE.AD_REPLICATION.IDRANGESTART](../../../source/tables/adempiere.ad_replication.md) | `latest."idrangestart"` |
| `IDRANGEEND` | `decimal(38,0)` |  |  | [ADEMPIERE.AD_REPLICATION.IDRANGEEND](../../../source/tables/adempiere.ad_replication.md) | `latest."idrangeend"` |
| `REMOTE_CLIENT_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_REPLICATION.REMOTE_CLIENT_ID](../../../source/tables/adempiere.ad_replication.md) | `latest."remote_client_id"` |
| `REMOTE_ORG_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_REPLICATION.REMOTE_ORG_ID](../../../source/tables/adempiere.ad_replication.md) | `latest."remote_org_id"` |
| `PREFIX` | `varchar` |  |  | [ADEMPIERE.AD_REPLICATION.PREFIX](../../../source/tables/adempiere.ad_replication.md) | `latest."prefix"` |
| `SUFFIX` | `varchar` |  |  | [ADEMPIERE.AD_REPLICATION.SUFFIX](../../../source/tables/adempiere.ad_replication.md) | `latest."suffix"` |
| `DATELASTRUN` | `timestamp(6)` |  |  | [ADEMPIERE.AD_REPLICATION.DATELASTRUN](../../../source/tables/adempiere.ad_replication.md) | `latest."datelastrun"` |
| `AD_REPLICATION_UU` | `varchar` |  |  | [ADEMPIERE.AD_REPLICATION.AD_REPLICATION_UU](../../../source/tables/adempiere.ad_replication.md) | `latest."ad_replication_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_REPLICATION_ID` | unique | primary-key | the source's primary key | — |
| `AD_REPLICATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `HOSTADDRESS` | not_null | not-null | the source column is NOT NULL | — |
| `HOSTPORT` | not_null | not-null | the source column is NOT NULL | — |
| `AD_REPLICATIONSTRATEGY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_REPLICATIONSTRATEGY_ID` | relationships → ADEMPIERE__AD_REPLICATIONSTRATEGY."AD_REPLICATIONSTRATEGY_ID" | foreign-key | foreign key ADREPLICATIONSTRATEGY_ADREP | — |
| `ISRMIOVERHTTP` | not_null | not-null | the source column is NOT NULL | — |
| `REMOTE_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key REMOTECLIENT_ADREPLICATION | — |
| `REMOTE_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key REMOTEORG_ADREPLICATION | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_REPLICATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_REPLICATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_REPLICATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_REPLICATION_ID",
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
    "HOSTADDRESS",
    "HOSTPORT",
    "AD_REPLICATIONSTRATEGY_ID",
    case "ISRMIOVERHTTP" when 'Y' then true when 'N' then false end as "ISRMIOVERHTTP",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "IDRANGESTART",
    "IDRANGEEND",
    "REMOTE_CLIENT_ID",
    "REMOTE_ORG_ID",
    "PREFIX",
    "SUFFIX",
    "DATELASTRUN",
    "AD_REPLICATION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
