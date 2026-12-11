---
title: "ADEMPIERE__PA_RATIOELEMENT"
order: 945
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.7d3690
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__PA_RATIOELEMENT

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_RATIOELEMENT](../../../source/tables/adempiere.pa_ratioelement.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_RATIOELEMENT` |
| Relation | `silver_ADEMPIERE.PA_RATIOELEMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_RATIOELEMENT.sql` |
| Materialized | table |
| Key | PA_RATIOELEMENT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `PA_RATIOELEMENT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.PA_RATIOELEMENT.PA_RATIOELEMENT_ID](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."pa_ratioelement_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_RATIOELEMENT.AD_CLIENT_ID](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.PA_RATIOELEMENT.AD_ORG_ID](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.PA_RATIOELEMENT.ISACTIVE](../../../source/tables/adempiere.pa_ratioelement.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_RATIOELEMENT.CREATED](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_RATIOELEMENT.CREATEDBY](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.PA_RATIOELEMENT.UPDATED](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.PA_RATIOELEMENT.UPDATEDBY](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.PA_RATIOELEMENT.NAME](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.PA_RATIOELEMENT.DESCRIPTION](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."description"` |
| `PA_RATIO_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID" | [ADEMPIERE.PA_RATIOELEMENT.PA_RATIO_ID](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."pa_ratio_id"` |
| `RATIOOPERAND` | `varchar` |  | not_null, accepted_values ['D', 'M', 'N', 'P'] | [ADEMPIERE.PA_RATIOELEMENT.RATIOOPERAND](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."ratiooperand"` |
| `RATIOELEMENTTYPE` | `varchar` |  | not_null, accepted_values ['A', 'C', 'R', 'X'] | [ADEMPIERE.PA_RATIOELEMENT.RATIOELEMENTTYPE](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."ratioelementtype"` |
| `ACCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.PA_RATIOELEMENT.ACCOUNT_ID](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."account_id"` |
| `PA_RATIOUSED_ID` | `bigint` |  | relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID" | [ADEMPIERE.PA_RATIOELEMENT.PA_RATIOUSED_ID](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."pa_ratioused_id"` |
| `PA_MEASURECALC_ID` | `bigint` |  | relationships → ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID" | [ADEMPIERE.PA_RATIOELEMENT.PA_MEASURECALC_ID](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."pa_measurecalc_id"` |
| `CONSTANTVALUE` | `decimal(38,0)` |  |  | [ADEMPIERE.PA_RATIOELEMENT.CONSTANTVALUE](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."constantvalue"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.PA_RATIOELEMENT.SEQNO](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."seqno"` |
| `POSTINGTYPE` | `varchar` |  | accepted_values ['A', 'B', 'E', 'R', 'S'] | [ADEMPIERE.PA_RATIOELEMENT.POSTINGTYPE](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."postingtype"` |
| `PA_RATIOELEMENT_UU` | `varchar` |  |  | [ADEMPIERE.PA_RATIOELEMENT.PA_RATIOELEMENT_UU](../../../source/tables/adempiere.pa_ratioelement.md) | `latest."pa_ratioelement_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `PA_RATIOELEMENT_ID` | unique | primary-key | the source's primary key | — |
| `PA_RATIOELEMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `PA_RATIO_ID` | not_null | not-null | the source column is NOT NULL | — |
| `PA_RATIO_ID` | relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID" | foreign-key | foreign key PARATIO_PARATIOELEMENT | — |
| `RATIOOPERAND` | not_null | not-null | the source column is NOT NULL | — |
| `RATIOOPERAND` | accepted_values ['D', 'M', 'N', 'P'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `RATIOELEMENTTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `RATIOELEMENTTYPE` | accepted_values ['A', 'C', 'R', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ACCOUNT_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUE_PARATIOELEMENT | — |
| `PA_RATIOUSED_ID` | relationships → ADEMPIERE__PA_RATIO."PA_RATIO_ID" | foreign-key | foreign key PARATIOUSED_PARATIOELEMENT | — |
| `PA_MEASURECALC_ID` | relationships → ADEMPIERE__PA_MEASURECALC."PA_MEASURECALC_ID" | foreign-key | foreign key PAMEASURECALC_PARATIOELEMENT | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `POSTINGTYPE` | accepted_values ['A', 'B', 'E', 'R', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_RATIOELEMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_RATIOELEMENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_RATIOELEMENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_RATIOELEMENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "PA_RATIO_ID",
    "RATIOOPERAND",
    "RATIOELEMENTTYPE",
    "ACCOUNT_ID",
    "PA_RATIOUSED_ID",
    "PA_MEASURECALC_ID",
    "CONSTANTVALUE",
    "SEQNO",
    "POSTINGTYPE",
    "PA_RATIOELEMENT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
