---
title: "ADEMPIERE__C_ADDRESSVALIDATIONCFG"
order: 556
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.159a4f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_ADDRESSVALIDATIONCFG

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ADDRESSVALIDATIONCFG](../../../source/tables/adempiere.c_addressvalidationcfg.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ADDRESSVALIDATIONCFG` |
| Relation | `silver_ADEMPIERE.C_ADDRESSVALIDATIONCFG` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ADDRESSVALIDATIONCFG.sql` |
| Materialized | table |
| Key | C_ADDRESSVALIDATIONCFG_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.AD_CLIENT_ID](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.AD_ORG_ID](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."ad_org_id"` |
| `ADDRESSVALIDATIONCLASS` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.ADDRESSVALIDATIONCLASS](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."addressvalidationclass"` |
| `C_ADDRESSVALIDATIONCFG_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.C_ADDRESSVALIDATIONCFG_ID](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."c_addressvalidationcfg_id"` |
| `C_ADDRESSVALIDATIONCFG_UU` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.C_ADDRESSVALIDATIONCFG_UU](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."c_addressvalidationcfg_uu"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.CREATED](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.CREATEDBY](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.DESCRIPTION](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."description"` |
| `HOSTADDRESS` | `varchar` |  | not_null | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.HOSTADDRESS](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."hostaddress"` |
| `HOSTPORT` | `bigint` |  | not_null | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.HOSTPORT](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."hostport"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.ISACTIVE](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.NAME](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."name"` |
| `PROXYADDRESS` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.PROXYADDRESS](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."proxyaddress"` |
| `PROXYLOGON` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.PROXYLOGON](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."proxylogon"` |
| `PROXYPASSWORD` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.PROXYPASSWORD](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."proxypassword"` |
| `PROXYPORT` | `bigint` |  |  | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.PROXYPORT](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."proxyport"` |
| `SERVICEPATH` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.SERVICEPATH](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."servicepath"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.UPDATED](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ADDRESSVALIDATIONCFG.UPDATEDBY](../../../source/tables/adempiere.c_addressvalidationcfg.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CADDRESSVALIDATIONCFG | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CADDRESSVALIDATIONCFG | — |
| `C_ADDRESSVALIDATIONCFG_ID` | unique | primary-key | the source's primary key | — |
| `C_ADDRESSVALIDATIONCFG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_CADDRESSVALIDATIONCF | — |
| `HOSTADDRESS` | not_null | not-null | the source column is NOT NULL | — |
| `HOSTPORT` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_CADDRESSVALIDATIONCF | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ADDRESSVALIDATIONCFG') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ADDRESSVALIDATIONCFG') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ADDRESSVALIDATIONCFG_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "ADDRESSVALIDATIONCLASS",
    "C_ADDRESSVALIDATIONCFG_ID",
    "C_ADDRESSVALIDATIONCFG_UU",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HOSTADDRESS",
    "HOSTPORT",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "PROXYADDRESS",
    "PROXYLOGON",
    "PROXYPASSWORD",
    "PROXYPORT",
    "SERVICEPATH",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
