---
title: "ADEMPIERE__W_ADVERTISEMENT"
order: 1038
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.05144d
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__W_ADVERTISEMENT

|  |  |
|---|---|
| Source | [ADEMPIERE.W_ADVERTISEMENT](../../../source/tables/adempiere.w_advertisement.md) |
| Bronze | `bronze_idem_ADEMPIERE.W_ADVERTISEMENT` |
| Relation | `silver_ADEMPIERE.W_ADVERTISEMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__W_ADVERTISEMENT.sql` |
| Materialized | table |
| Key | W_ADVERTISEMENT_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `W_ADVERTISEMENT_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.W_ADVERTISEMENT.W_ADVERTISEMENT_ID](../../../source/tables/adempiere.w_advertisement.md) | `latest."w_advertisement_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.W_ADVERTISEMENT.AD_CLIENT_ID](../../../source/tables/adempiere.w_advertisement.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.W_ADVERTISEMENT.AD_ORG_ID](../../../source/tables/adempiere.w_advertisement.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `varchar` |  | not_null | [ADEMPIERE.W_ADVERTISEMENT.ISACTIVE](../../../source/tables/adempiere.w_advertisement.md) | `latest."isactive"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.W_ADVERTISEMENT.CREATED](../../../source/tables/adempiere.w_advertisement.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.W_ADVERTISEMENT.CREATEDBY](../../../source/tables/adempiere.w_advertisement.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.W_ADVERTISEMENT.UPDATED](../../../source/tables/adempiere.w_advertisement.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.W_ADVERTISEMENT.UPDATEDBY](../../../source/tables/adempiere.w_advertisement.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.W_ADVERTISEMENT.NAME](../../../source/tables/adempiere.w_advertisement.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.W_ADVERTISEMENT.DESCRIPTION](../../../source/tables/adempiere.w_advertisement.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.W_ADVERTISEMENT.HELP](../../../source/tables/adempiere.w_advertisement.md) | `latest."help"` |
| `ISSELFSERVICE` | `varchar` |  | not_null | [ADEMPIERE.W_ADVERTISEMENT.ISSELFSERVICE](../../../source/tables/adempiere.w_advertisement.md) | `latest."isselfservice"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.W_ADVERTISEMENT.C_BPARTNER_ID](../../../source/tables/adempiere.w_advertisement.md) | `latest."c_bpartner_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.W_ADVERTISEMENT.AD_USER_ID](../../../source/tables/adempiere.w_advertisement.md) | `latest."ad_user_id"` |
| `W_CLICKCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__W_CLICKCOUNT."W_CLICKCOUNT_ID" | [ADEMPIERE.W_ADVERTISEMENT.W_CLICKCOUNT_ID](../../../source/tables/adempiere.w_advertisement.md) | `latest."w_clickcount_id"` |
| `W_COUNTERCOUNT_ID` | `bigint` |  | relationships → ADEMPIERE__W_COUNTERCOUNT."W_COUNTERCOUNT_ID" | [ADEMPIERE.W_ADVERTISEMENT.W_COUNTERCOUNT_ID](../../../source/tables/adempiere.w_advertisement.md) | `latest."w_countercount_id"` |
| `VALIDFROM` | `timestamp(6)` |  |  | [ADEMPIERE.W_ADVERTISEMENT.VALIDFROM](../../../source/tables/adempiere.w_advertisement.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  |  | [ADEMPIERE.W_ADVERTISEMENT.VALIDTO](../../../source/tables/adempiere.w_advertisement.md) | `latest."validto"` |
| `IMAGEURL` | `varchar` |  |  | [ADEMPIERE.W_ADVERTISEMENT.IMAGEURL](../../../source/tables/adempiere.w_advertisement.md) | `latest."imageurl"` |
| `ADTEXT` | `varchar` |  |  | [ADEMPIERE.W_ADVERTISEMENT.ADTEXT](../../../source/tables/adempiere.w_advertisement.md) | `latest."adtext"` |
| `WEBPARAM1` | `varchar` |  |  | [ADEMPIERE.W_ADVERTISEMENT.WEBPARAM1](../../../source/tables/adempiere.w_advertisement.md) | `latest."webparam1"` |
| `WEBPARAM2` | `varchar` |  |  | [ADEMPIERE.W_ADVERTISEMENT.WEBPARAM2](../../../source/tables/adempiere.w_advertisement.md) | `latest."webparam2"` |
| `WEBPARAM3` | `varchar` |  |  | [ADEMPIERE.W_ADVERTISEMENT.WEBPARAM3](../../../source/tables/adempiere.w_advertisement.md) | `latest."webparam3"` |
| `WEBPARAM4` | `varchar` |  |  | [ADEMPIERE.W_ADVERTISEMENT.WEBPARAM4](../../../source/tables/adempiere.w_advertisement.md) | `latest."webparam4"` |
| `PUBLISHSTATUS` | `varchar` |  | not_null | [ADEMPIERE.W_ADVERTISEMENT.PUBLISHSTATUS](../../../source/tables/adempiere.w_advertisement.md) | `latest."publishstatus"` |
| `VERSION` | `bigint` |  |  | [ADEMPIERE.W_ADVERTISEMENT.VERSION](../../../source/tables/adempiere.w_advertisement.md) | `latest."version"` |
| `PROCESSING` | `varchar` |  |  | [ADEMPIERE.W_ADVERTISEMENT.PROCESSING](../../../source/tables/adempiere.w_advertisement.md) | `latest."processing"` |
| `W_ADVERTISEMENT_UU` | `varchar` |  |  | [ADEMPIERE.W_ADVERTISEMENT.W_ADVERTISEMENT_UU](../../../source/tables/adempiere.w_advertisement.md) | `latest."w_advertisement_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `W_ADVERTISEMENT_ID` | unique | primary-key | the source's primary key | — |
| `W_ADVERTISEMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_WADVERTISEMENT | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_WADVERTISEMENT | — |
| `W_CLICKCOUNT_ID` | relationships → ADEMPIERE__W_CLICKCOUNT."W_CLICKCOUNT_ID" | foreign-key | foreign key WCLICKCOUNT_WADVERTISEMENT | — |
| `W_COUNTERCOUNT_ID` | relationships → ADEMPIERE__W_COUNTERCOUNT."W_COUNTERCOUNT_ID" | foreign-key | foreign key WCOUNTERCOUNT_WADVERTISEMENT | — |
| `PUBLISHSTATUS` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='W_ADVERTISEMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'W_ADVERTISEMENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "W_ADVERTISEMENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "W_ADVERTISEMENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "ISSELFSERVICE",
    "C_BPARTNER_ID",
    "AD_USER_ID",
    "W_CLICKCOUNT_ID",
    "W_COUNTERCOUNT_ID",
    "VALIDFROM",
    "VALIDTO",
    "IMAGEURL",
    "ADTEXT",
    "WEBPARAM1",
    "WEBPARAM2",
    "WEBPARAM3",
    "WEBPARAM4",
    "PUBLISHSTATUS",
    "VERSION",
    "PROCESSING",
    "W_ADVERTISEMENT_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
