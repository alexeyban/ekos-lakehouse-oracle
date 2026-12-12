---
title: "ADEMPIERE__C_ADDRESSVALIDATION"
order: 555
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.ab67a5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_ADDRESSVALIDATION

The silver table `silver_ADEMPIERE.C_ADDRESSVALIDATION` holds the source table `ADEMPIERE.C_ADDRESSVALIDATION` cleaned and typed for use: 17 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ADDRESSVALIDATION](../../../source/data-model/c/c_addressvalidation.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ADDRESSVALIDATION` |
| Relation | `silver_ADEMPIERE.C_ADDRESSVALIDATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ADDRESSVALIDATION.sql` |
| Materialized | table |
| Key | C_ADDRESSVALIDATION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_ADDRESSVALIDATION.AD_CLIENT_ID](../../../source/data-model/c/c_addressvalidation.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_ADDRESSVALIDATION.AD_ORG_ID](../../../source/data-model/c/c_addressvalidation.md) | `latest."ad_org_id"` |
| `C_ADDRESSVALIDATION_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_ADDRESSVALIDATION.C_ADDRESSVALIDATION_ID](../../../source/data-model/c/c_addressvalidation.md) | `latest."c_addressvalidation_id"` |
| `C_ADDRESSVALIDATION_UU` | `varchar` |  | [ADEMPIERE.C_ADDRESSVALIDATION.C_ADDRESSVALIDATION_UU](../../../source/data-model/c/c_addressvalidation.md) | `latest."c_addressvalidation_uu"` |
| `C_ADDRESSVALIDATIONCFG_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_ADDRESSVALIDATIONCFG."C_ADDRESSVALIDATIONCFG_ID" | [ADEMPIERE.C_ADDRESSVALIDATION.C_ADDRESSVALIDATIONCFG_ID](../../../source/data-model/c/c_addressvalidation.md) | `latest."c_addressvalidationcfg_id"` |
| `CONNECTIONKEY` | `varchar` |  | [ADEMPIERE.C_ADDRESSVALIDATION.CONNECTIONKEY](../../../source/data-model/c/c_addressvalidation.md) | `latest."connectionkey"` |
| `CONNECTIONPASSWORD` | `varchar` | not_null | [ADEMPIERE.C_ADDRESSVALIDATION.CONNECTIONPASSWORD](../../../source/data-model/c/c_addressvalidation.md) | `latest."connectionpassword"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ADDRESSVALIDATION.CREATED](../../../source/data-model/c/c_addressvalidation.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ADDRESSVALIDATION.CREATEDBY](../../../source/data-model/c/c_addressvalidation.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_ADDRESSVALIDATION.ISACTIVE](../../../source/data-model/c/c_addressvalidation.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_ADDRESSVALIDATION.NAME](../../../source/data-model/c/c_addressvalidation.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_ADDRESSVALIDATION.UPDATED](../../../source/data-model/c/c_addressvalidation.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_ADDRESSVALIDATION.UPDATEDBY](../../../source/data-model/c/c_addressvalidation.md) | `latest."updatedby"` |
| `USERID` | `varchar` | not_null | [ADEMPIERE.C_ADDRESSVALIDATION.USERID](../../../source/data-model/c/c_addressvalidation.md) | `latest."userid"` |
| `SHIPPERACCOUNT` | `varchar` |  | [ADEMPIERE.C_ADDRESSVALIDATION.SHIPPERACCOUNT](../../../source/data-model/c/c_addressvalidation.md) | `latest."shipperaccount"` |
| `SHIPPERMETER` | `varchar` |  | [ADEMPIERE.C_ADDRESSVALIDATION.SHIPPERMETER](../../../source/data-model/c/c_addressvalidation.md) | `latest."shippermeter"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.C_ADDRESSVALIDATION.SEQNO](../../../source/data-model/c/c_addressvalidation.md) | `latest."seqno"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CADDRESSVALIDATION |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CADDRESSVALIDATION |
| `C_ADDRESSVALIDATION_ID` | unique | primary-key | the source's primary key |
| `C_ADDRESSVALIDATION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ADDRESSVALIDATIONCFG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_ADDRESSVALIDATIONCFG_ID` | relationships → ADEMPIERE__C_ADDRESSVALIDATIONCFG."C_ADDRESSVALIDATIONCFG_ID" | foreign-key | foreign key CADDRESSVALIDATIONCFG_CADDRESS |
| `CONNECTIONPASSWORD` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_CADDRESSVALIDATION |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_CADDRESSVALIDATION |
| `USERID` | not_null | not-null | the source column is NOT NULL |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ADDRESSVALIDATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ADDRESSVALIDATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ADDRESSVALIDATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_ADDRESSVALIDATION_ID",
    "C_ADDRESSVALIDATION_UU",
    "C_ADDRESSVALIDATIONCFG_ID",
    "CONNECTIONKEY",
    "CONNECTIONPASSWORD",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "USERID",
    "SHIPPERACCOUNT",
    "SHIPPERMETER",
    "SEQNO",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
