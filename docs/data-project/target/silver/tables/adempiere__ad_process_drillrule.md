---
title: "ADEMPIERE__AD_PROCESS_DRILLRULE"
order: 319
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.faad25
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_PROCESS_DRILLRULE

The silver table `silver_ADEMPIERE.AD_PROCESS_DRILLRULE` holds the source table `ADEMPIERE.AD_PROCESS_DRILLRULE` cleaned and typed for use: 18 column(s) checked by 19 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_PROCESS_DRILLRULE](../../../source/data-model/ad/ad_process_drillrule.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_PROCESS_DRILLRULE` |
| Relation | `silver_ADEMPIERE.AD_PROCESS_DRILLRULE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_PROCESS_DRILLRULE.sql` |
| Materialized | table |
| Key | AD_PROCESS_DRILLRULE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_PROCESS_DRILLRULE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_PROCESS_DRILLRULE_ID](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."ad_process_drillrule_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_CLIENT_ID](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_ORG_ID](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_PROCESS_DRILLRULE.ISACTIVE](../../../source/data-model/ad/ad_process_drillrule.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PROCESS_DRILLRULE.CREATED](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PROCESS_DRILLRULE.CREATEDBY](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_PROCESS_DRILLRULE.UPDATED](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_PROCESS_DRILLRULE.UPDATEDBY](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_PROCESS_DRILLRULE.NAME](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_PROCESS_DRILLRULE.DESCRIPTION](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."description"` |
| `SHOWHELP` | `varchar` | accepted values `A` Ask user (for future use), `N` Don&#039;t show help, `S` Run silently - Take Defaults, `Y` Show Help | [ADEMPIERE.AD_PROCESS_DRILLRULE.SHOWHELP](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."showhelp"` |
| `AD_PROCESS_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_PROCESS_ID](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."ad_process_id"` |
| `AD_TABLE_ID` | `bigint` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_TABLE_ID](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."ad_table_id"` |
| `AD_REPORTVIEW_ID` | `bigint` | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID" | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_REPORTVIEW_ID](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."ad_reportview_id"` |
| `AD_PRINTFORMAT_ID` | `bigint` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_PRINTFORMAT_ID](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."ad_printformat_id"` |
| `AD_PROCESS_DRILLRULE_UU` | `varchar` |  | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_PROCESS_DRILLRULE_UU](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."ad_process_drillrule_uu"` |
| `AD_PROCESS_PARA_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID" | [ADEMPIERE.AD_PROCESS_DRILLRULE.AD_PROCESS_PARA_ID](../../../source/data-model/ad/ad_process_drillrule.md) | `latest."ad_process_para_id"` |
| `ISVALID` | `boolean` | not_null | [ADEMPIERE.AD_PROCESS_DRILLRULE.ISVALID](../../../source/data-model/ad/ad_process_drillrule.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_PROCESS_DRILLRULE_ID` | unique | primary-key | the source's primary key |
| `AD_PROCESS_DRILLRULE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `SHOWHELP` | accepted values `A` Ask user (for future use), `N` Don&#039;t show help, `S` Run silently - Take Defaults, `Y` Show Help | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_PROCESS_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PROCESS_ID` | relationships → ADEMPIERE__AD_PROCESS."AD_PROCESS_ID" | foreign-key | foreign key ADPROCESS_ADDRILLRULE |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADDRILLRULE |
| `AD_REPORTVIEW_ID` | relationships → ADEMPIERE__AD_REPORTVIEW."AD_REPORTVIEW_ID" | foreign-key | foreign key ADREPORTVIEW_ADPROCESSDRILLRUL |
| `AD_PRINTFORMAT_ID` | relationships → ADEMPIERE__AD_PRINTFORMAT."AD_PRINTFORMAT_ID" | foreign-key | foreign key ADPRINTFORMAT_ADDRILLRULE |
| `AD_PROCESS_PARA_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_PROCESS_PARA_ID` | relationships → ADEMPIERE__AD_PROCESS_PARA."AD_PROCESS_PARA_ID" | foreign-key | foreign key ADPROCESSPARA_ADPROCESSDRILLRU |
| `ISVALID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_PROCESS_DRILLRULE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_PROCESS_DRILLRULE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_PROCESS_DRILLRULE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_PROCESS_DRILLRULE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "SHOWHELP",
    "AD_PROCESS_ID",
    "AD_TABLE_ID",
    "AD_REPORTVIEW_ID",
    "AD_PRINTFORMAT_ID",
    "AD_PROCESS_DRILLRULE_UU",
    "AD_PROCESS_PARA_ID",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
