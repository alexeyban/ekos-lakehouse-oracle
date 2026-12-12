---
title: "ADEMPIERE__A_REGISTRATIONATTRIBUTE"
order: 495
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.458e90
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_REGISTRATIONATTRIBUTE

The silver table `silver_ADEMPIERE.A_REGISTRATIONATTRIBUTE` holds the source table `ADEMPIERE.A_REGISTRATIONATTRIBUTE` cleaned and typed for use: 16 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_REGISTRATIONATTRIBUTE](../../../source/data-model/a/a_registrationattribute.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_REGISTRATIONATTRIBUTE` |
| Relation | `silver_ADEMPIERE.A_REGISTRATIONATTRIBUTE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_REGISTRATIONATTRIBUTE.sql` |
| Materialized | table |
| Key | A_REGISTRATIONATTRIBUTE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_REGISTRATIONATTRIBUTE_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.A_REGISTRATIONATTRIBUTE_ID](../../../source/data-model/a/a_registrationattribute.md) | `latest."a_registrationattribute_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.AD_CLIENT_ID](../../../source/data-model/a/a_registrationattribute.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.AD_ORG_ID](../../../source/data-model/a/a_registrationattribute.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.ISACTIVE](../../../source/data-model/a/a_registrationattribute.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.CREATED](../../../source/data-model/a/a_registrationattribute.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.CREATEDBY](../../../source/data-model/a/a_registrationattribute.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.UPDATED](../../../source/data-model/a/a_registrationattribute.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.UPDATEDBY](../../../source/data-model/a/a_registrationattribute.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.NAME](../../../source/data-model/a/a_registrationattribute.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.DESCRIPTION](../../../source/data-model/a/a_registrationattribute.md) | `latest."description"` |
| `SEQNO` | `bigint` | not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.SEQNO](../../../source/data-model/a/a_registrationattribute.md) | `latest."seqno"` |
| `AD_REFERENCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.AD_REFERENCE_ID](../../../source/data-model/a/a_registrationattribute.md) | `latest."ad_reference_id"` |
| `COLUMNNAME` | `varchar` |  | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.COLUMNNAME](../../../source/data-model/a/a_registrationattribute.md) | `latest."columnname"` |
| `AD_REFERENCE_VALUE_ID` | `bigint` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.AD_REFERENCE_VALUE_ID](../../../source/data-model/a/a_registrationattribute.md) | `latest."ad_reference_value_id"` |
| `ISSELFSERVICE` | `boolean` | not_null | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.ISSELFSERVICE](../../../source/data-model/a/a_registrationattribute.md) | `CASE latest."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_REGISTRATIONATTRIBUTE_UU` | `varchar` |  | [ADEMPIERE.A_REGISTRATIONATTRIBUTE.A_REGISTRATIONATTRIBUTE_UU](../../../source/data-model/a/a_registrationattribute.md) | `latest."a_registrationattribute_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_REGISTRATIONATTRIBUTE_ID` | unique | primary-key | the source's primary key |
| `A_REGISTRATIONATTRIBUTE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `SEQNO` | not_null | not-null | the source column is NOT NULL |
| `AD_REFERENCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCE_AREGATTRIBUTE |
| `AD_REFERENCE_VALUE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key ADREFERENCEVALUE_AREGATTRIBUTE |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_REGISTRATIONATTRIBUTE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_REGISTRATIONATTRIBUTE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_REGISTRATIONATTRIBUTE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_REGISTRATIONATTRIBUTE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "SEQNO",
    "AD_REFERENCE_ID",
    "COLUMNNAME",
    "AD_REFERENCE_VALUE_ID",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    "A_REGISTRATIONATTRIBUTE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
