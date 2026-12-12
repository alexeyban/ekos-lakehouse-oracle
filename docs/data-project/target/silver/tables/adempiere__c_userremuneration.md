---
title: "ADEMPIERE__C_USERREMUNERATION"
order: 735
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.426941
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_USERREMUNERATION

The silver table `silver_ADEMPIERE.C_USERREMUNERATION` holds the source table `ADEMPIERE.C_USERREMUNERATION` cleaned and typed for use: 18 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_USERREMUNERATION](../../../source/data-model/c/c_userremuneration.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_USERREMUNERATION` |
| Relation | `silver_ADEMPIERE.C_USERREMUNERATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_USERREMUNERATION.sql` |
| Materialized | table |
| Key | C_USERREMUNERATION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_USERREMUNERATION_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_USERREMUNERATION.C_USERREMUNERATION_ID](../../../source/data-model/c/c_userremuneration.md) | `latest."c_userremuneration_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_USERREMUNERATION.AD_CLIENT_ID](../../../source/data-model/c/c_userremuneration.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_USERREMUNERATION.AD_ORG_ID](../../../source/data-model/c/c_userremuneration.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_USERREMUNERATION.ISACTIVE](../../../source/data-model/c/c_userremuneration.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_USERREMUNERATION.CREATED](../../../source/data-model/c/c_userremuneration.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_USERREMUNERATION.CREATEDBY](../../../source/data-model/c/c_userremuneration.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_USERREMUNERATION.UPDATED](../../../source/data-model/c/c_userremuneration.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_USERREMUNERATION.UPDATEDBY](../../../source/data-model/c/c_userremuneration.md) | `latest."updatedby"` |
| `AD_USER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_USERREMUNERATION.AD_USER_ID](../../../source/data-model/c/c_userremuneration.md) | `latest."ad_user_id"` |
| `C_REMUNERATION_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_REMUNERATION."C_REMUNERATION_ID" | [ADEMPIERE.C_USERREMUNERATION.C_REMUNERATION_ID](../../../source/data-model/c/c_userremuneration.md) | `latest."c_remuneration_id"` |
| `VALIDFROM` | `timestamp(6)` | not_null | [ADEMPIERE.C_USERREMUNERATION.VALIDFROM](../../../source/data-model/c/c_userremuneration.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.C_USERREMUNERATION.VALIDTO](../../../source/data-model/c/c_userremuneration.md) | `latest."validto"` |
| `GROSSRAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_USERREMUNERATION.GROSSRAMT](../../../source/data-model/c/c_userremuneration.md) | `latest."grossramt"` |
| `GROSSRCOST` | `decimal(38,10)` | not_null | [ADEMPIERE.C_USERREMUNERATION.GROSSRCOST](../../../source/data-model/c/c_userremuneration.md) | `latest."grossrcost"` |
| `OVERTIMEAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_USERREMUNERATION.OVERTIMEAMT](../../../source/data-model/c/c_userremuneration.md) | `latest."overtimeamt"` |
| `OVERTIMECOST` | `decimal(38,10)` | not_null | [ADEMPIERE.C_USERREMUNERATION.OVERTIMECOST](../../../source/data-model/c/c_userremuneration.md) | `latest."overtimecost"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_USERREMUNERATION.DESCRIPTION](../../../source/data-model/c/c_userremuneration.md) | `latest."description"` |
| `C_USERREMUNERATION_UU` | `varchar` |  | [ADEMPIERE.C_USERREMUNERATION.C_USERREMUNERATION_UU](../../../source/data-model/c/c_userremuneration.md) | `latest."c_userremuneration_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_USERREMUNERATION_ID` | unique | primary-key | the source's primary key |
| `C_USERREMUNERATION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CUSERREMUNERATION |
| `C_REMUNERATION_ID` | not_null | not-null | the source column is NOT NULL |
| `C_REMUNERATION_ID` | relationships → ADEMPIERE__C_REMUNERATION."C_REMUNERATION_ID" | foreign-key | foreign key CREMUNERATION_CUSERREM |
| `VALIDFROM` | not_null | not-null | the source column is NOT NULL |
| `GROSSRAMT` | not_null | not-null | the source column is NOT NULL |
| `GROSSRCOST` | not_null | not-null | the source column is NOT NULL |
| `OVERTIMEAMT` | not_null | not-null | the source column is NOT NULL |
| `OVERTIMECOST` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_USERREMUNERATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_USERREMUNERATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_USERREMUNERATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_USERREMUNERATION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_USER_ID",
    "C_REMUNERATION_ID",
    "VALIDFROM",
    "VALIDTO",
    "GROSSRAMT",
    "GROSSRCOST",
    "OVERTIMEAMT",
    "OVERTIMECOST",
    "DESCRIPTION",
    "C_USERREMUNERATION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
