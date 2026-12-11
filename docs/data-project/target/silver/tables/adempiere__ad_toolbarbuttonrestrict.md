---
title: "ADEMPIERE__AD_TOOLBARBUTTONRESTRICT"
order: 378
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.5e28f8
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_TOOLBARBUTTONRESTRICT

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT` |
| Relation | `silver_ADEMPIERE.AD_TOOLBARBUTTONRESTRICT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_TOOLBARBUTTONRESTRICT.sql` |
| Materialized | table |
| Key | AD_TOOLBARBUTTONRESTRICT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `ACTION` | `varchar` |  | not_null, accepted_values ['B', 'D', 'F', 'I', 'P', 'R', 'T', 'W', 'X'] | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.ACTION](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."action"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.AD_CLIENT_ID](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.AD_ORG_ID](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."ad_org_id"` |
| `AD_ROLE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.AD_ROLE_ID](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."ad_role_id"` |
| `AD_TOOLBARBUTTON_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TOOLBARBUTTON."AD_TOOLBARBUTTON_ID" | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.AD_TOOLBARBUTTON_ID](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."ad_toolbarbutton_id"` |
| `AD_TOOLBARBUTTONRESTRICT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.AD_TOOLBARBUTTONRESTRICT_ID](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."ad_toolbarbuttonrestrict_id"` |
| `AD_WINDOW_ID` | `bigint` |  | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.AD_WINDOW_ID](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."ad_window_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.CREATED](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.CREATEDBY](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.ISACTIVE](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.UPDATED](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.UPDATEDBY](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."updatedby"` |
| `AD_TOOLBARBUTTONRESTRICT_UU` | `varchar` |  |  | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.AD_TOOLBARBUTTONRESTRICT_UU](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."ad_toolbarbuttonrestrict_uu"` |
| `AD_PROCESS_ID` | `bigint` |  | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.AD_PROCESS_ID](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."ad_process_id"` |
| `ISEXCLUDE` | `boolean` |  | not_null | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.ISEXCLUDE](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `CASE latest."isexclude" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_TAB_ID` | `bigint` |  | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.AD_TOOLBARBUTTONRESTRICT.AD_TAB_ID](../../../source/tables/adempiere.ad_toolbarbuttonrestrict.md) | `latest."ad_tab_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `ACTION` | not_null | not-null | the source column is NOT NULL | — |
| `ACTION` | accepted_values ['B', 'D', 'F', 'I', 'P', 'R', 'T', 'W', 'X'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADTOOLBARBUTTONRESTRICT | — |
| `AD_TOOLBARBUTTON_ID` | relationships → ADEMPIERE__AD_TOOLBARBUTTON."AD_TOOLBARBUTTON_ID" | foreign-key | foreign key ADTOOLBARBUTTON_ADTOOLBARBUTTO | — |
| `AD_TOOLBARBUTTONRESTRICT_ID` | unique | primary-key | the source's primary key | — |
| `AD_TOOLBARBUTTONRESTRICT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADTOOLBARBUTTONRESTRI | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADTOOLBARBUTTONRESTR | — |
| `ISEXCLUDE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key ADTAB_ADTOOLBARBUTTONRESTRICT | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_TOOLBARBUTTONRESTRICT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_TOOLBARBUTTONRESTRICT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_TOOLBARBUTTONRESTRICT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "ACTION",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "AD_ROLE_ID",
    "AD_TOOLBARBUTTON_ID",
    "AD_TOOLBARBUTTONRESTRICT_ID",
    "AD_WINDOW_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "AD_TOOLBARBUTTONRESTRICT_UU",
    "AD_PROCESS_ID",
    case "ISEXCLUDE" when 'Y' then true when 'N' then false end as "ISEXCLUDE",
    "AD_TAB_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
