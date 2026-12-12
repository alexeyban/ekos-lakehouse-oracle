---
title: "ADEMPIERE__C_REMUNERATION"
order: 692
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.1b6924
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_REMUNERATION

The silver table `silver_ADEMPIERE.C_REMUNERATION` holds the source table `ADEMPIERE.C_REMUNERATION` cleaned and typed for use: 18 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_REMUNERATION](../../../source/data-model/c/c_remuneration.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_REMUNERATION` |
| Relation | `silver_ADEMPIERE.C_REMUNERATION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_REMUNERATION.sql` |
| Materialized | table |
| Key | C_REMUNERATION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_REMUNERATION_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_REMUNERATION.C_REMUNERATION_ID](../../../source/data-model/c/c_remuneration.md) | `latest."c_remuneration_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_REMUNERATION.AD_CLIENT_ID](../../../source/data-model/c/c_remuneration.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_REMUNERATION.AD_ORG_ID](../../../source/data-model/c/c_remuneration.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_REMUNERATION.ISACTIVE](../../../source/data-model/c/c_remuneration.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_REMUNERATION.CREATED](../../../source/data-model/c/c_remuneration.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_REMUNERATION.CREATEDBY](../../../source/data-model/c/c_remuneration.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_REMUNERATION.UPDATED](../../../source/data-model/c/c_remuneration.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_REMUNERATION.UPDATEDBY](../../../source/data-model/c/c_remuneration.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_REMUNERATION.NAME](../../../source/data-model/c/c_remuneration.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_REMUNERATION.DESCRIPTION](../../../source/data-model/c/c_remuneration.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.C_REMUNERATION.HELP](../../../source/data-model/c/c_remuneration.md) | `latest."help"` |
| `REMUNERATIONTYPE` | `varchar` | not_null, accepted values `B` Bi-Weekly, `D` Daily, `H` Hourly, `M` Monthly, `T` Twice Monthly, `W` Weekly | [ADEMPIERE.C_REMUNERATION.REMUNERATIONTYPE](../../../source/data-model/c/c_remuneration.md) | `latest."remunerationtype"` |
| `STANDARDHOURS` | `bigint` | not_null | [ADEMPIERE.C_REMUNERATION.STANDARDHOURS](../../../source/data-model/c/c_remuneration.md) | `latest."standardhours"` |
| `GROSSRAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_REMUNERATION.GROSSRAMT](../../../source/data-model/c/c_remuneration.md) | `latest."grossramt"` |
| `GROSSRCOST` | `decimal(38,10)` | not_null | [ADEMPIERE.C_REMUNERATION.GROSSRCOST](../../../source/data-model/c/c_remuneration.md) | `latest."grossrcost"` |
| `OVERTIMEAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_REMUNERATION.OVERTIMEAMT](../../../source/data-model/c/c_remuneration.md) | `latest."overtimeamt"` |
| `OVERTIMECOST` | `decimal(38,10)` | not_null | [ADEMPIERE.C_REMUNERATION.OVERTIMECOST](../../../source/data-model/c/c_remuneration.md) | `latest."overtimecost"` |
| `C_REMUNERATION_UU` | `varchar` |  | [ADEMPIERE.C_REMUNERATION.C_REMUNERATION_UU](../../../source/data-model/c/c_remuneration.md) | `latest."c_remuneration_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_REMUNERATION_ID` | unique | primary-key | the source's primary key |
| `C_REMUNERATION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `REMUNERATIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `REMUNERATIONTYPE` | accepted values `B` Bi-Weekly, `D` Daily, `H` Hourly, `M` Monthly, `T` Twice Monthly, `W` Weekly | code-list | the application model's list (code-declared; the dictionary can add values) |
| `STANDARDHOURS` | not_null | not-null | the source column is NOT NULL |
| `GROSSRAMT` | not_null | not-null | the source column is NOT NULL |
| `GROSSRCOST` | not_null | not-null | the source column is NOT NULL |
| `OVERTIMEAMT` | not_null | not-null | the source column is NOT NULL |
| `OVERTIMECOST` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_REMUNERATION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_REMUNERATION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_REMUNERATION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_REMUNERATION_ID",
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
    "REMUNERATIONTYPE",
    "STANDARDHOURS",
    "GROSSRAMT",
    "GROSSRCOST",
    "OVERTIMEAMT",
    "OVERTIMECOST",
    "C_REMUNERATION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
