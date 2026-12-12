---
title: "ADEMPIERE__PA_COLORSCHEMA"
order: 931
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.087baa
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__PA_COLORSCHEMA

The silver table `silver_ADEMPIERE.PA_COLORSCHEMA` holds the source table `ADEMPIERE.PA_COLORSCHEMA` cleaned and typed for use: 20 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.PA_COLORSCHEMA](../../../source/data-model/pa/pa_colorschema.md) |
| Bronze | `bronze_idem_ADEMPIERE.PA_COLORSCHEMA` |
| Relation | `silver_ADEMPIERE.PA_COLORSCHEMA` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__PA_COLORSCHEMA.sql` |
| Materialized | table |
| Key | PA_COLORSCHEMA_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `PA_COLORSCHEMA_ID` | `bigint` | unique, not_null | [ADEMPIERE.PA_COLORSCHEMA.PA_COLORSCHEMA_ID](../../../source/data-model/pa/pa_colorschema.md) | `latest."pa_colorschema_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.PA_COLORSCHEMA.AD_CLIENT_ID](../../../source/data-model/pa/pa_colorschema.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.PA_COLORSCHEMA.AD_ORG_ID](../../../source/data-model/pa/pa_colorschema.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.PA_COLORSCHEMA.ISACTIVE](../../../source/data-model/pa/pa_colorschema.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_COLORSCHEMA.CREATED](../../../source/data-model/pa/pa_colorschema.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_COLORSCHEMA.CREATEDBY](../../../source/data-model/pa/pa_colorschema.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.PA_COLORSCHEMA.UPDATED](../../../source/data-model/pa/pa_colorschema.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.PA_COLORSCHEMA.UPDATEDBY](../../../source/data-model/pa/pa_colorschema.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.PA_COLORSCHEMA.NAME](../../../source/data-model/pa/pa_colorschema.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.PA_COLORSCHEMA.DESCRIPTION](../../../source/data-model/pa/pa_colorschema.md) | `latest."description"` |
| `MARK1PERCENT` | `bigint` | not_null | [ADEMPIERE.PA_COLORSCHEMA.MARK1PERCENT](../../../source/data-model/pa/pa_colorschema.md) | `latest."mark1percent"` |
| `AD_PRINTCOLOR1_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.PA_COLORSCHEMA.AD_PRINTCOLOR1_ID](../../../source/data-model/pa/pa_colorschema.md) | `latest."ad_printcolor1_id"` |
| `MARK2PERCENT` | `bigint` | not_null | [ADEMPIERE.PA_COLORSCHEMA.MARK2PERCENT](../../../source/data-model/pa/pa_colorschema.md) | `latest."mark2percent"` |
| `AD_PRINTCOLOR2_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.PA_COLORSCHEMA.AD_PRINTCOLOR2_ID](../../../source/data-model/pa/pa_colorschema.md) | `latest."ad_printcolor2_id"` |
| `MARK3PERCENT` | `bigint` |  | [ADEMPIERE.PA_COLORSCHEMA.MARK3PERCENT](../../../source/data-model/pa/pa_colorschema.md) | `latest."mark3percent"` |
| `AD_PRINTCOLOR3_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.PA_COLORSCHEMA.AD_PRINTCOLOR3_ID](../../../source/data-model/pa/pa_colorschema.md) | `latest."ad_printcolor3_id"` |
| `MARK4PERCENT` | `bigint` |  | [ADEMPIERE.PA_COLORSCHEMA.MARK4PERCENT](../../../source/data-model/pa/pa_colorschema.md) | `latest."mark4percent"` |
| `AD_PRINTCOLOR4_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | [ADEMPIERE.PA_COLORSCHEMA.AD_PRINTCOLOR4_ID](../../../source/data-model/pa/pa_colorschema.md) | `latest."ad_printcolor4_id"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.PA_COLORSCHEMA.ENTITYTYPE](../../../source/data-model/pa/pa_colorschema.md) | `latest."entitytype"` |
| `PA_COLORSCHEMA_UU` | `varchar` |  | [ADEMPIERE.PA_COLORSCHEMA.PA_COLORSCHEMA_UU](../../../source/data-model/pa/pa_colorschema.md) | `latest."pa_colorschema_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `PA_COLORSCHEMA_ID` | unique | primary-key | the source's primary key |
| `PA_COLORSCHEMA_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `MARK1PERCENT` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTCOLOR1_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTCOLOR1_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR1_PACOLORSCHEMA |
| `MARK2PERCENT` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTCOLOR2_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PRINTCOLOR2_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR2_PACOLORSCHEMA |
| `AD_PRINTCOLOR3_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR3_PACOLORSCHEMA |
| `AD_PRINTCOLOR4_ID` | relationships → ADEMPIERE__AD_PRINTCOLOR."AD_PRINTCOLOR_ID" | foreign-key | foreign key ADPRINTCOLOR4_PACOLORSCHEMA |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_PACOLORSCHEMA |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='PA_COLORSCHEMA') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'PA_COLORSCHEMA') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "PA_COLORSCHEMA_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "PA_COLORSCHEMA_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "MARK1PERCENT",
    "AD_PRINTCOLOR1_ID",
    "MARK2PERCENT",
    "AD_PRINTCOLOR2_ID",
    "MARK3PERCENT",
    "AD_PRINTCOLOR3_ID",
    "MARK4PERCENT",
    "AD_PRINTCOLOR4_ID",
    "ENTITYTYPE",
    "PA_COLORSCHEMA_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
