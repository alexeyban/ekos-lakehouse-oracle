---
title: "ADEMPIERE__C_TAXPROVIDER"
order: 727
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.6d4ada
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_TAXPROVIDER

The silver table `silver_ADEMPIERE.C_TAXPROVIDER` holds the source table `ADEMPIERE.C_TAXPROVIDER` cleaned and typed for use: 16 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_TAXPROVIDER](../../../source/data-model/c/c_taxprovider.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_TAXPROVIDER` |
| Relation | `silver_ADEMPIERE.C_TAXPROVIDER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_TAXPROVIDER.sql` |
| Materialized | table |
| Key | C_TAXPROVIDER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `ACCOUNT` | `varchar` |  | [ADEMPIERE.C_TAXPROVIDER.ACCOUNT](../../../source/data-model/c/c_taxprovider.md) | `latest."account"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_TAXPROVIDER.AD_CLIENT_ID](../../../source/data-model/c/c_taxprovider.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_TAXPROVIDER.AD_ORG_ID](../../../source/data-model/c/c_taxprovider.md) | `latest."ad_org_id"` |
| `C_TAXPROVIDER_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_TAXPROVIDER.C_TAXPROVIDER_ID](../../../source/data-model/c/c_taxprovider.md) | `latest."c_taxprovider_id"` |
| `C_TAXPROVIDER_UU` | `varchar` |  | [ADEMPIERE.C_TAXPROVIDER.C_TAXPROVIDER_UU](../../../source/data-model/c/c_taxprovider.md) | `latest."c_taxprovider_uu"` |
| `C_TAXPROVIDERCFG_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_TAXPROVIDERCFG."C_TAXPROVIDERCFG_ID" | [ADEMPIERE.C_TAXPROVIDER.C_TAXPROVIDERCFG_ID](../../../source/data-model/c/c_taxprovider.md) | `latest."c_taxprovidercfg_id"` |
| `COMPANYCODE` | `varchar` |  | [ADEMPIERE.C_TAXPROVIDER.COMPANYCODE](../../../source/data-model/c/c_taxprovider.md) | `latest."companycode"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_TAXPROVIDER.CREATED](../../../source/data-model/c/c_taxprovider.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_TAXPROVIDER.CREATEDBY](../../../source/data-model/c/c_taxprovider.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_TAXPROVIDER.ISACTIVE](../../../source/data-model/c/c_taxprovider.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LICENSE` | `varchar` |  | [ADEMPIERE.C_TAXPROVIDER.LICENSE](../../../source/data-model/c/c_taxprovider.md) | `latest."license"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_TAXPROVIDER.NAME](../../../source/data-model/c/c_taxprovider.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_TAXPROVIDER.UPDATED](../../../source/data-model/c/c_taxprovider.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_TAXPROVIDER.UPDATEDBY](../../../source/data-model/c/c_taxprovider.md) | `latest."updatedby"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.C_TAXPROVIDER.SEQNO](../../../source/data-model/c/c_taxprovider.md) | `latest."seqno"` |
| `VALIDATECONNECTION` | `varchar` |  | [ADEMPIERE.C_TAXPROVIDER.VALIDATECONNECTION](../../../source/data-model/c/c_taxprovider.md) | `latest."validateconnection"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CTAXPROVIDER |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CTAXPROVIDER |
| `C_TAXPROVIDER_ID` | unique | primary-key | the source's primary key |
| `C_TAXPROVIDER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_TAXPROVIDERCFG_ID` | not_null | not-null | the source column is NOT NULL |
| `C_TAXPROVIDERCFG_ID` | relationships → ADEMPIERE__C_TAXPROVIDERCFG."C_TAXPROVIDERCFG_ID" | foreign-key | foreign key CTAXPROVIDERCFG_CTAXPROVIDER |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_CTAXPROVIDER |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_CTAXPROVIDER |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_TAXPROVIDER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_TAXPROVIDER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_TAXPROVIDER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "ACCOUNT",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_TAXPROVIDER_ID",
    "C_TAXPROVIDER_UU",
    "C_TAXPROVIDERCFG_ID",
    "COMPANYCODE",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "LICENSE",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "SEQNO",
    "VALIDATECONNECTION",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
