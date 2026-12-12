---
title: "ADEMPIERE__AD_USERDEF_INFO_RELATED"
order: 400
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e94463
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERDEF_INFO_RELATED

The silver table `silver_ADEMPIERE.AD_USERDEF_INFO_RELATED` holds the source table `ADEMPIERE.AD_USERDEF_INFO_RELATED` cleaned and typed for use: 16 column(s) checked by 13 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERDEF_INFO_RELATED](../../../source/data-model/ad/ad_userdef_info_related.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERDEF_INFO_RELATED` |
| Relation | `silver_ADEMPIERE.AD_USERDEF_INFO_RELATED` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERDEF_INFO_RELATED.sql` |
| Materialized | table |
| Key | AD_USERDEF_INFO_RELATED_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_USERDEF_INFO_RELATED_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERDEF_INFO_RELATED.AD_USERDEF_INFO_RELATED_ID](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."ad_userdef_info_related_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO_RELATED.AD_CLIENT_ID](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO_RELATED.AD_ORG_ID](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERDEF_INFO_RELATED.ISACTIVE](../../../source/data-model/ad/ad_userdef_info_related.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_INFO_RELATED.CREATED](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO_RELATED.CREATEDBY](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERDEF_INFO_RELATED.UPDATED](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERDEF_INFO_RELATED.UPDATEDBY](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."updatedby"` |
| `AD_USERDEF_INFO_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USERDEF_INFO."AD_USERDEF_INFO_ID" | [ADEMPIERE.AD_USERDEF_INFO_RELATED.AD_USERDEF_INFO_ID](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."ad_userdef_info_id"` |
| `AD_INFORELATED_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_INFORELATED."AD_INFORELATED_ID" | [ADEMPIERE.AD_USERDEF_INFO_RELATED.AD_INFORELATED_ID](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."ad_inforelated_id"` |
| `NAME` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_RELATED.NAME](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_RELATED.DESCRIPTION](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_RELATED.HELP](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."help"` |
| `AD_USERDEF_INFO_RELATED_UU` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_RELATED.AD_USERDEF_INFO_RELATED_UU](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."ad_userdef_info_related_uu"` |
| `DISPLAYLOGIC` | `varchar` |  | [ADEMPIERE.AD_USERDEF_INFO_RELATED.DISPLAYLOGIC](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."displaylogic"` |
| `SEQNO` | `bigint` |  | [ADEMPIERE.AD_USERDEF_INFO_RELATED.SEQNO](../../../source/data-model/ad/ad_userdef_info_related.md) | `latest."seqno"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_USERDEF_INFO_RELATED_ID` | unique | primary-key | the source's primary key |
| `AD_USERDEF_INFO_RELATED_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_USERDEF_INFO_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USERDEF_INFO_ID` | relationships → ADEMPIERE__AD_USERDEF_INFO."AD_USERDEF_INFO_ID" | foreign-key | foreign key ADUSERDEFINFO_ADUSERDEFINFOREL |
| `AD_INFORELATED_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_INFORELATED_ID` | relationships → ADEMPIERE__AD_INFORELATED."AD_INFORELATED_ID" | foreign-key | foreign key ADINFORELATED_ADUSERDEFINFOREL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERDEF_INFO_RELATED') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERDEF_INFO_RELATED') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERDEF_INFO_RELATED_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERDEF_INFO_RELATED_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_USERDEF_INFO_ID",
    "AD_INFORELATED_ID",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "AD_USERDEF_INFO_RELATED_UU",
    "DISPLAYLOGIC",
    "SEQNO",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
