---
title: "ADEMPIERE__AD_LDAPPROCESSOR"
order: 273
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.c50801
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_LDAPPROCESSOR

The silver table `silver_ADEMPIERE.AD_LDAPPROCESSOR` holds the source table `ADEMPIERE.AD_LDAPPROCESSOR` cleaned and typed for use: 17 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_LDAPPROCESSOR](../../../source/data-model/ad/ad_ldapprocessor.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_LDAPPROCESSOR` |
| Relation | `silver_ADEMPIERE.AD_LDAPPROCESSOR` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_LDAPPROCESSOR.sql` |
| Materialized | table |
| Key | AD_LDAPPROCESSOR_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_LDAPPROCESSOR_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_LDAPPROCESSOR.AD_LDAPPROCESSOR_ID](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."ad_ldapprocessor_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_LDAPPROCESSOR.AD_CLIENT_ID](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_LDAPPROCESSOR.AD_ORG_ID](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."ad_org_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_LDAPPROCESSOR.CREATED](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_LDAPPROCESSOR.CREATEDBY](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_LDAPPROCESSOR.UPDATED](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_LDAPPROCESSOR.UPDATEDBY](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."updatedby"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_LDAPPROCESSOR.ISACTIVE](../../../source/data-model/ad/ad_ldapprocessor.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_LDAPPROCESSOR.NAME](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_LDAPPROCESSOR.DESCRIPTION](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."description"` |
| `LDAPPORT` | `bigint` | not_null | [ADEMPIERE.AD_LDAPPROCESSOR.LDAPPORT](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."ldapport"` |
| `DATELASTRUN` | `timestamp(6)` |  | [ADEMPIERE.AD_LDAPPROCESSOR.DATELASTRUN](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."datelastrun"` |
| `DATENEXTRUN` | `timestamp(6)` |  | [ADEMPIERE.AD_LDAPPROCESSOR.DATENEXTRUN](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."datenextrun"` |
| `SUPERVISOR_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_LDAPPROCESSOR.SUPERVISOR_ID](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."supervisor_id"` |
| `KEEPLOGDAYS` | `bigint` | not_null | [ADEMPIERE.AD_LDAPPROCESSOR.KEEPLOGDAYS](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."keeplogdays"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.AD_LDAPPROCESSOR.PROCESSING](../../../source/data-model/ad/ad_ldapprocessor.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_LDAPPROCESSOR_UU` | `varchar` |  | [ADEMPIERE.AD_LDAPPROCESSOR.AD_LDAPPROCESSOR_UU](../../../source/data-model/ad/ad_ldapprocessor.md) | `latest."ad_ldapprocessor_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_LDAPPROCESSOR_ID` | unique | primary-key | the source's primary key |
| `AD_LDAPPROCESSOR_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `LDAPPORT` | not_null | not-null | the source column is NOT NULL |
| `SUPERVISOR_ID` | not_null | not-null | the source column is NOT NULL |
| `SUPERVISOR_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADLDAPPROCESSOR |
| `KEEPLOGDAYS` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_LDAPPROCESSOR') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_LDAPPROCESSOR') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_LDAPPROCESSOR_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_LDAPPROCESSOR_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "DESCRIPTION",
    "LDAPPORT",
    "DATELASTRUN",
    "DATENEXTRUN",
    "SUPERVISOR_ID",
    "KEEPLOGDAYS",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "AD_LDAPPROCESSOR_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
