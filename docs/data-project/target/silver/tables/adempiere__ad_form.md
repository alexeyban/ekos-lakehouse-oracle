---
title: "ADEMPIERE__AD_FORM"
order: 245
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.6ee4c4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_FORM

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_FORM](../../../source/tables/adempiere.ad_form.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_FORM` |
| Relation | `silver_ADEMPIERE.AD_FORM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_FORM.sql` |
| Materialized | table |
| Key | AD_FORM_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_FORM_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_FORM.AD_FORM_ID](../../../source/tables/adempiere.ad_form.md) | `latest."ad_form_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_FORM.AD_CLIENT_ID](../../../source/tables/adempiere.ad_form.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.AD_FORM.AD_ORG_ID](../../../source/tables/adempiere.ad_form.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_FORM.ISACTIVE](../../../source/tables/adempiere.ad_form.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_FORM.CREATED](../../../source/tables/adempiere.ad_form.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_FORM.CREATEDBY](../../../source/tables/adempiere.ad_form.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_FORM.UPDATED](../../../source/tables/adempiere.ad_form.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.AD_FORM.UPDATEDBY](../../../source/tables/adempiere.ad_form.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_FORM.NAME](../../../source/tables/adempiere.ad_form.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_FORM.DESCRIPTION](../../../source/tables/adempiere.ad_form.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_FORM.HELP](../../../source/tables/adempiere.ad_form.md) | `latest."help"` |
| `ACCESSLEVEL` | `varchar` |  | not_null, accepted_values ['1', '2', '3', '4', '6', '7'] | [ADEMPIERE.AD_FORM.ACCESSLEVEL](../../../source/tables/adempiere.ad_form.md) | `latest."accesslevel"` |
| `CLASSNAME` | `varchar` |  |  | [ADEMPIERE.AD_FORM.CLASSNAME](../../../source/tables/adempiere.ad_form.md) | `latest."classname"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_FORM.ENTITYTYPE](../../../source/tables/adempiere.ad_form.md) | `latest."entitytype"` |
| `ISBETAFUNCTIONALITY` | `boolean` |  | not_null | [ADEMPIERE.AD_FORM.ISBETAFUNCTIONALITY](../../../source/tables/adempiere.ad_form.md) | `CASE latest."isbetafunctionality" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `JSPURL` | `varchar` |  |  | [ADEMPIERE.AD_FORM.JSPURL](../../../source/tables/adempiere.ad_form.md) | `latest."jspurl"` |
| `AD_FORM_UU` | `varchar` |  |  | [ADEMPIERE.AD_FORM.AD_FORM_UU](../../../source/tables/adempiere.ad_form.md) | `latest."ad_form_uu"` |
| `AD_CTXHELP_ID` | `bigint` |  | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | [ADEMPIERE.AD_FORM.AD_CTXHELP_ID](../../../source/tables/adempiere.ad_form.md) | `latest."ad_ctxhelp_id"` |
| `IMAGEURL` | `varchar` |  |  | [ADEMPIERE.AD_FORM.IMAGEURL](../../../source/tables/adempiere.ad_form.md) | `latest."imageurl"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_FORM_ID` | unique | primary-key | the source's primary key | — |
| `AD_FORM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ACCESSLEVEL` | not_null | not-null | the source column is NOT NULL | — |
| `ACCESSLEVEL` | accepted_values ['1', '2', '3', '4', '6', '7'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADFORM | — |
| `ISBETAFUNCTIONALITY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CTXHELP_ID` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | foreign-key | foreign key ADCTXHELP_ADFORM | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_FORM') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_FORM') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_FORM_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_FORM_ID",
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
    "ACCESSLEVEL",
    "CLASSNAME",
    "ENTITYTYPE",
    case "ISBETAFUNCTIONALITY" when 'Y' then true when 'N' then false end as "ISBETAFUNCTIONALITY",
    "JSPURL",
    "AD_FORM_UU",
    "AD_CTXHELP_ID",
    "IMAGEURL",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
