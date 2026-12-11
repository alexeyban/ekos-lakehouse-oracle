---
title: "ADEMPIERE__C_ACCTSCHEMA_GL"
order: 551
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.baf1e0
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_ACCTSCHEMA_GL

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ACCTSCHEMA_GL](../../../source/tables/adempiere.c_acctschema_gl.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ACCTSCHEMA_GL` |
| Relation | `silver_ADEMPIERE.C_ACCTSCHEMA_GL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ACCTSCHEMA_GL.sql` |
| Materialized | table |
| Key | C_ACCTSCHEMA_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_ACCTSCHEMA_ID` | `bigint` |  | unique, not_null, relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.C_ACCTSCHEMA_ID](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."c_acctschema_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_GL.AD_CLIENT_ID](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_GL.AD_ORG_ID](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_GL.ISACTIVE](../../../source/tables/adempiere.c_acctschema_gl.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_GL.CREATED](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_GL.CREATEDBY](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_GL.UPDATED](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_GL.UPDATEDBY](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."updatedby"` |
| `USESUSPENSEBALANCING` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_GL.USESUSPENSEBALANCING](../../../source/tables/adempiere.c_acctschema_gl.md) | `CASE latest."usesuspensebalancing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SUSPENSEBALANCING_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.SUSPENSEBALANCING_ACCT](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."suspensebalancing_acct"` |
| `USESUSPENSEERROR` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_GL.USESUSPENSEERROR](../../../source/tables/adempiere.c_acctschema_gl.md) | `CASE latest."usesuspenseerror" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SUSPENSEERROR_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.SUSPENSEERROR_ACCT](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."suspenseerror_acct"` |
| `USECURRENCYBALANCING` | `boolean` |  | not_null | [ADEMPIERE.C_ACCTSCHEMA_GL.USECURRENCYBALANCING](../../../source/tables/adempiere.c_acctschema_gl.md) | `CASE latest."usecurrencybalancing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CURRENCYBALANCING_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.CURRENCYBALANCING_ACCT](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."currencybalancing_acct"` |
| `RETAINEDEARNING_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.RETAINEDEARNING_ACCT](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."retainedearning_acct"` |
| `INCOMESUMMARY_ACCT` | `bigint` |  | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.INCOMESUMMARY_ACCT](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."incomesummary_acct"` |
| `INTERCOMPANYDUETO_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.INTERCOMPANYDUETO_ACCT](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."intercompanydueto_acct"` |
| `INTERCOMPANYDUEFROM_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.INTERCOMPANYDUEFROM_ACCT](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."intercompanyduefrom_acct"` |
| `PPVOFFSET_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.PPVOFFSET_ACCT](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."ppvoffset_acct"` |
| `COMMITMENTOFFSET_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.COMMITMENTOFFSET_ACCT](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."commitmentoffset_acct"` |
| `COMMITMENTOFFSETSALES_ACCT` | `bigint` |  | not_null, relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | [ADEMPIERE.C_ACCTSCHEMA_GL.COMMITMENTOFFSETSALES_ACCT](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."commitmentoffsetsales_acct"` |
| `C_ACCTSCHEMA_GL_UU` | `varchar` |  |  | [ADEMPIERE.C_ACCTSCHEMA_GL.C_ACCTSCHEMA_GL_UU](../../../source/tables/adempiere.c_acctschema_gl.md) | `latest."c_acctschema_gl_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_ACCTSCHEMA_ID` | unique | primary-key | the source's primary key | — |
| `C_ACCTSCHEMA_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ACCTSCHEMA_ID` | relationships → ADEMPIERE__C_ACCTSCHEMA."C_ACCTSCHEMA_ID" | foreign-key | foreign key CACCTSCHEMA_CACCTSCHEMAGL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `USESUSPENSEBALANCING` | not_null | not-null | the source column is NOT NULL | — |
| `SUSPENSEBALANCING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_SUSPENSEBALANCING_CSCHEMAGL | — |
| `USESUSPENSEERROR` | not_null | not-null | the source column is NOT NULL | — |
| `SUSPENSEERROR_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_SUSPENSEERROR_CSCHEMAGL | — |
| `USECURRENCYBALANCING` | not_null | not-null | the source column is NOT NULL | — |
| `CURRENCYBALANCING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_CURRENCYBALANCING_CSCHEMAGL | — |
| `RETAINEDEARNING_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_RETAINEDEARNING_CSCHEMAGL | — |
| `INCOMESUMMARY_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_INCOMESUMMARY_CSCHEMAGL | — |
| `INTERCOMPANYDUETO_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `INTERCOMPANYDUETO_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_INTERCOMPANYDUETO_CSCHEMAGL | — |
| `INTERCOMPANYDUEFROM_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `INTERCOMPANYDUEFROM_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_INTERCOMPANYDUEFROM_CSCHEMA | — |
| `PPVOFFSET_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `PPVOFFSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key VC_PPVOFFSET_CSCHEMAGL | — |
| `COMMITMENTOFFSET_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `COMMITMENTOFFSET_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key COMMITMENTOFFSET_CACCTSCHEMAGL | — |
| `COMMITMENTOFFSETSALES_ACCT` | not_null | not-null | the source column is NOT NULL | — |
| `COMMITMENTOFFSETSALES_ACCT` | relationships → ADEMPIERE__C_VALIDCOMBINATION."C_VALIDCOMBINATION_ID" | foreign-key | foreign key COMMITMENTOFFSETSALES_CACCTSCH | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ACCTSCHEMA_GL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ACCTSCHEMA_GL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ACCTSCHEMA_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_ACCTSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    case "USESUSPENSEBALANCING" when 'Y' then true when 'N' then false end as "USESUSPENSEBALANCING",
    "SUSPENSEBALANCING_ACCT",
    case "USESUSPENSEERROR" when 'Y' then true when 'N' then false end as "USESUSPENSEERROR",
    "SUSPENSEERROR_ACCT",
    case "USECURRENCYBALANCING" when 'Y' then true when 'N' then false end as "USECURRENCYBALANCING",
    "CURRENCYBALANCING_ACCT",
    "RETAINEDEARNING_ACCT",
    "INCOMESUMMARY_ACCT",
    "INTERCOMPANYDUETO_ACCT",
    "INTERCOMPANYDUEFROM_ACCT",
    "PPVOFFSET_ACCT",
    "COMMITMENTOFFSET_ACCT",
    "COMMITMENTOFFSETSALES_ACCT",
    "C_ACCTSCHEMA_GL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
