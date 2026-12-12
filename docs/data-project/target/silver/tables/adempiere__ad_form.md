---
title: "ADEMPIERE__AD_FORM"
order: 245
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.32ca9e
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_FORM

The silver table `silver_ADEMPIERE.AD_FORM` holds the source table `ADEMPIERE.AD_FORM` cleaned and typed for use: 19 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_FORM](../../../source/data-model/ad/ad_form.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_FORM` |
| Relation | `silver_ADEMPIERE.AD_FORM` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_FORM.sql` |
| Materialized | table |
| Key | AD_FORM_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_FORM_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_FORM.AD_FORM_ID](../../../source/data-model/ad/ad_form.md) | `latest."ad_form_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_FORM.AD_CLIENT_ID](../../../source/data-model/ad/ad_form.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_FORM.AD_ORG_ID](../../../source/data-model/ad/ad_form.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_FORM.ISACTIVE](../../../source/data-model/ad/ad_form.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_FORM.CREATED](../../../source/data-model/ad/ad_form.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_FORM.CREATEDBY](../../../source/data-model/ad/ad_form.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_FORM.UPDATED](../../../source/data-model/ad/ad_form.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_FORM.UPDATEDBY](../../../source/data-model/ad/ad_form.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_FORM.NAME](../../../source/data-model/ad/ad_form.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_FORM.DESCRIPTION](../../../source/data-model/ad/ad_form.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_FORM.HELP](../../../source/data-model/ad/ad_form.md) | `latest."help"` |
| `ACCESSLEVEL` | `varchar` | not_null, accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All | [ADEMPIERE.AD_FORM.ACCESSLEVEL](../../../source/data-model/ad/ad_form.md) | `latest."accesslevel"` |
| `CLASSNAME` | `varchar` |  | [ADEMPIERE.AD_FORM.CLASSNAME](../../../source/data-model/ad/ad_form.md) | `latest."classname"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_FORM.ENTITYTYPE](../../../source/data-model/ad/ad_form.md) | `latest."entitytype"` |
| `ISBETAFUNCTIONALITY` | `boolean` | not_null | [ADEMPIERE.AD_FORM.ISBETAFUNCTIONALITY](../../../source/data-model/ad/ad_form.md) | `CASE latest."isbetafunctionality" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `JSPURL` | `varchar` |  | [ADEMPIERE.AD_FORM.JSPURL](../../../source/data-model/ad/ad_form.md) | `latest."jspurl"` |
| `AD_FORM_UU` | `varchar` |  | [ADEMPIERE.AD_FORM.AD_FORM_UU](../../../source/data-model/ad/ad_form.md) | `latest."ad_form_uu"` |
| `AD_CTXHELP_ID` | `bigint` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | [ADEMPIERE.AD_FORM.AD_CTXHELP_ID](../../../source/data-model/ad/ad_form.md) | `latest."ad_ctxhelp_id"` |
| `IMAGEURL` | `varchar` |  | [ADEMPIERE.AD_FORM.IMAGEURL](../../../source/data-model/ad/ad_form.md) | `latest."imageurl"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_FORM_ID` | unique | primary-key | the source's primary key |
| `AD_FORM_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ACCESSLEVEL` | not_null | not-null | the source column is NOT NULL |
| `ACCESSLEVEL` | accepted values `1` Organization, `2` Client only, `3` Client+Organization, `4` System only, `6` System+Client, `7` All | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADFORM |
| `ISBETAFUNCTIONALITY` | not_null | not-null | the source column is NOT NULL |
| `AD_CTXHELP_ID` | relationships → ADEMPIERE__AD_CTXHELP."AD_CTXHELP_ID" | foreign-key | foreign key ADCTXHELP_ADFORM |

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
