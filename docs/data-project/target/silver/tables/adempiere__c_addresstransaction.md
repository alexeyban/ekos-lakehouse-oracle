---
title: "ADEMPIERE__C_ADDRESSTRANSACTION"
order: 554
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.ee3e6e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_ADDRESSTRANSACTION

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ADDRESSTRANSACTION](../../../source/tables/adempiere.c_addresstransaction.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ADDRESSTRANSACTION` |
| Relation | `silver_ADEMPIERE.C_ADDRESSTRANSACTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ADDRESSTRANSACTION.sql` |
| Materialized | table |
| Key | C_ADDRESSTRANSACTION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_ADDRESSTRANSACTION.AD_CLIENT_ID](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ADDRESSTRANSACTION.AD_ORG_ID](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."ad_org_id"` |
| `ADDRESS1` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.ADDRESS1](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."address1"` |
| `ADDRESS2` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.ADDRESS2](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."address2"` |
| `ADDRESS3` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.ADDRESS3](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."address3"` |
| `ADDRESS4` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.ADDRESS4](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."address4"` |
| `C_ADDRESSTRANSACTION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_ADDRESSTRANSACTION.C_ADDRESSTRANSACTION_ID](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."c_addresstransaction_id"` |
| `C_ADDRESSTRANSACTION_UU` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.C_ADDRESSTRANSACTION_UU](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."c_addresstransaction_uu"` |
| `C_ADDRESSVALIDATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ADDRESSVALIDATION."C_ADDRESSVALIDATION_ID" | [ADEMPIERE.C_ADDRESSTRANSACTION.C_ADDRESSVALIDATION_ID](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."c_addressvalidation_id"` |
| `C_LOCATION_ID` | `bigint` |  | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | [ADEMPIERE.C_ADDRESSTRANSACTION.C_LOCATION_ID](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."c_location_id"` |
| `CITY` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.CITY](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."city"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ADDRESSTRANSACTION.CREATED](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ADDRESSTRANSACTION.CREATEDBY](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_ADDRESSTRANSACTION.ISACTIVE](../../../source/tables/adempiere.c_addresstransaction.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISVALID` | `boolean` |  | not_null | [ADEMPIERE.C_ADDRESSTRANSACTION.ISVALID](../../../source/tables/adempiere.c_addresstransaction.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTAL` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.POSTAL](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."postal"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_ADDRESSTRANSACTION.PROCESSED](../../../source/tables/adempiere.c_addresstransaction.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REGION` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.REGION](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."region"` |
| `RESULT` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.RESULT](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."result"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ADDRESSTRANSACTION.UPDATED](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ADDRESSTRANSACTION.UPDATEDBY](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."updatedby"` |
| `COUNTRY` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.COUNTRY](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."country"` |
| `COMMENTS` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.COMMENTS](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."comments"` |
| `ADDRESS5` | `varchar` |  |  | [ADEMPIERE.C_ADDRESSTRANSACTION.ADDRESS5](../../../source/tables/adempiere.c_addresstransaction.md) | `latest."address5"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CADDRESSTRANSACTION | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CADDRESSTRANSACTION | — |
| `C_ADDRESSTRANSACTION_ID` | unique | primary-key | the source's primary key | — |
| `C_ADDRESSTRANSACTION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ADDRESSVALIDATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ADDRESSVALIDATION_ID` | relationships → ADEMPIERE__C_ADDRESSVALIDATION."C_ADDRESSVALIDATION_ID" | foreign-key | foreign key CADDRESSVALIDATION_CADDRESSTRA | — |
| `C_LOCATION_ID` | relationships → ADEMPIERE__C_LOCATION."C_LOCATION_ID" | foreign-key | foreign key CLOCATION_CADDRESSTRANSACTION | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_CADDRESSTRANSACTION | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `ISVALID` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_CADDRESSTRANSACTION | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ADDRESSTRANSACTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ADDRESSTRANSACTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ADDRESSTRANSACTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "ADDRESS1",
    "ADDRESS2",
    "ADDRESS3",
    "ADDRESS4",
    "C_ADDRESSTRANSACTION_ID",
    "C_ADDRESSTRANSACTION_UU",
    "C_ADDRESSVALIDATION_ID",
    "C_LOCATION_ID",
    "CITY",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    "POSTAL",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "REGION",
    "RESULT",
    "UPDATED",
    "UPDATEDBY",
    "COUNTRY",
    "COMMENTS",
    "ADDRESS5",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
