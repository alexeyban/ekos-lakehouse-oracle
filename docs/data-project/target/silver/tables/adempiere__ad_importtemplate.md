---
title: "ADEMPIERE__AD_IMPORTTEMPLATE"
order: 252
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.8a2526
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_IMPORTTEMPLATE

The silver table `silver_ADEMPIERE.AD_IMPORTTEMPLATE` holds the source table `ADEMPIERE.AD_IMPORTTEMPLATE` cleaned and typed for use: 19 column(s) checked by 24 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_IMPORTTEMPLATE](../../../source/data-model/ad/ad_importtemplate.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_IMPORTTEMPLATE` |
| Relation | `silver_ADEMPIERE.AD_IMPORTTEMPLATE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_IMPORTTEMPLATE.sql` |
| Materialized | table |
| Key | AD_IMPORTTEMPLATE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_IMPORTTEMPLATE.AD_CLIENT_ID](../../../source/data-model/ad/ad_importtemplate.md) | `latest."ad_client_id"` |
| `AD_IMPORTTEMPLATE_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_IMPORTTEMPLATE.AD_IMPORTTEMPLATE_ID](../../../source/data-model/ad/ad_importtemplate.md) | `latest."ad_importtemplate_id"` |
| `AD_IMPORTTEMPLATE_UU` | `varchar` |  | [ADEMPIERE.AD_IMPORTTEMPLATE.AD_IMPORTTEMPLATE_UU](../../../source/data-model/ad/ad_importtemplate.md) | `latest."ad_importtemplate_uu"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_IMPORTTEMPLATE.AD_ORG_ID](../../../source/data-model/ad/ad_importtemplate.md) | `latest."ad_org_id"` |
| `AD_TAB_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | [ADEMPIERE.AD_IMPORTTEMPLATE.AD_TAB_ID](../../../source/data-model/ad/ad_importtemplate.md) | `latest."ad_tab_id"` |
| `AD_WINDOW_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | [ADEMPIERE.AD_IMPORTTEMPLATE.AD_WINDOW_ID](../../../source/data-model/ad/ad_importtemplate.md) | `latest."ad_window_id"` |
| `CHARACTERSET` | `varchar` | not_null | [ADEMPIERE.AD_IMPORTTEMPLATE.CHARACTERSET](../../../source/data-model/ad/ad_importtemplate.md) | `latest."characterset"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_IMPORTTEMPLATE.CREATED](../../../source/data-model/ad/ad_importtemplate.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_IMPORTTEMPLATE.CREATEDBY](../../../source/data-model/ad/ad_importtemplate.md) | `latest."createdby"` |
| `CSVALIASHEADER` | `varchar` |  | [ADEMPIERE.AD_IMPORTTEMPLATE.CSVALIASHEADER](../../../source/data-model/ad/ad_importtemplate.md) | `latest."csvaliasheader"` |
| `CSVHEADER` | `varchar` | not_null | [ADEMPIERE.AD_IMPORTTEMPLATE.CSVHEADER](../../../source/data-model/ad/ad_importtemplate.md) | `latest."csvheader"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_IMPORTTEMPLATE.DESCRIPTION](../../../source/data-model/ad/ad_importtemplate.md) | `latest."description"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_IMPORTTEMPLATE.ISACTIVE](../../../source/data-model/ad/ad_importtemplate.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_IMPORTTEMPLATE.NAME](../../../source/data-model/ad/ad_importtemplate.md) | `latest."name"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_IMPORTTEMPLATE.UPDATED](../../../source/data-model/ad/ad_importtemplate.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_IMPORTTEMPLATE.UPDATEDBY](../../../source/data-model/ad/ad_importtemplate.md) | `latest."updatedby"` |
| `SEPARATORCHAR` | `varchar` | not_null | [ADEMPIERE.AD_IMPORTTEMPLATE.SEPARATORCHAR](../../../source/data-model/ad/ad_importtemplate.md) | `latest."separatorchar"` |
| `QUOTECHAR` | `varchar` | not_null | [ADEMPIERE.AD_IMPORTTEMPLATE.QUOTECHAR](../../../source/data-model/ad/ad_importtemplate.md) | `latest."quotechar"` |
| `IMPORTTEMPLATETYPE` | `varchar` | not_null, accepted values `CSV` Comma-separated values (CSV), `XLS` XLS, `XLSX` Excel (XLS/XLSX) | [ADEMPIERE.AD_IMPORTTEMPLATE.IMPORTTEMPLATETYPE](../../../source/data-model/ad/ad_importtemplate.md) | `latest."importtemplatetype"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADIMPORTTEMPLATE |
| `AD_IMPORTTEMPLATE_ID` | unique | primary-key | the source's primary key |
| `AD_IMPORTTEMPLATE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADIMPORTTEMPLATE |
| `AD_TAB_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TAB_ID` | relationships → ADEMPIERE__AD_TAB."AD_TAB_ID" | foreign-key | foreign key ADTAB_ADIMPORTTEMPLATE |
| `AD_WINDOW_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_WINDOW_ID` | relationships → ADEMPIERE__AD_WINDOW."AD_WINDOW_ID" | foreign-key | foreign key ADWINDOW_ADIMPORTTEMPLATE |
| `CHARACTERSET` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADIMPORTTEMPLATE |
| `CSVHEADER` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADIMPORTTEMPLATE |
| `SEPARATORCHAR` | not_null | not-null | the source column is NOT NULL |
| `QUOTECHAR` | not_null | not-null | the source column is NOT NULL |
| `IMPORTTEMPLATETYPE` | not_null | not-null | the source column is NOT NULL |
| `IMPORTTEMPLATETYPE` | accepted values `CSV` Comma-separated values (CSV), `XLS` XLS, `XLSX` Excel (XLS/XLSX) | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_IMPORTTEMPLATE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_IMPORTTEMPLATE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_IMPORTTEMPLATE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_IMPORTTEMPLATE_ID",
    "AD_IMPORTTEMPLATE_UU",
    "AD_ORG_ID",
    "AD_TAB_ID",
    "AD_WINDOW_ID",
    "CHARACTERSET",
    "CREATED",
    "CREATEDBY",
    "CSVALIASHEADER",
    "CSVHEADER",
    "DESCRIPTION",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "NAME",
    "UPDATED",
    "UPDATEDBY",
    "SEPARATORCHAR",
    "QUOTECHAR",
    "IMPORTTEMPLATETYPE",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
