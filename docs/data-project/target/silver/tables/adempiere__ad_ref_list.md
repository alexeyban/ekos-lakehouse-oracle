---
title: "ADEMPIERE__AD_REF_LIST"
order: 329
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e6aff5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_REF_LIST

The silver table `silver_ADEMPIERE.AD_REF_LIST` holds the source table `ADEMPIERE.AD_REF_LIST` cleaned and typed for use: 16 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_REF_LIST](../../../source/data-model/ad/ad_ref_list.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_REF_LIST` |
| Relation | `silver_ADEMPIERE.AD_REF_LIST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_REF_LIST.sql` |
| Materialized | table |
| Key | AD_REF_LIST_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_REF_LIST_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_REF_LIST.AD_REF_LIST_ID](../../../source/data-model/ad/ad_ref_list.md) | `latest."ad_ref_list_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_REF_LIST.AD_CLIENT_ID](../../../source/data-model/ad/ad_ref_list.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_REF_LIST.AD_ORG_ID](../../../source/data-model/ad/ad_ref_list.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_REF_LIST.ISACTIVE](../../../source/data-model/ad/ad_ref_list.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REF_LIST.CREATED](../../../source/data-model/ad/ad_ref_list.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REF_LIST.CREATEDBY](../../../source/data-model/ad/ad_ref_list.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_REF_LIST.UPDATED](../../../source/data-model/ad/ad_ref_list.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_REF_LIST.UPDATEDBY](../../../source/data-model/ad/ad_ref_list.md) | `latest."updatedby"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.AD_REF_LIST.VALUE](../../../source/data-model/ad/ad_ref_list.md) | `latest."value"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_REF_LIST.NAME](../../../source/data-model/ad/ad_ref_list.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_REF_LIST.DESCRIPTION](../../../source/data-model/ad/ad_ref_list.md) | `latest."description"` |
| `AD_REFERENCE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | [ADEMPIERE.AD_REF_LIST.AD_REFERENCE_ID](../../../source/data-model/ad/ad_ref_list.md) | `latest."ad_reference_id"` |
| `VALIDFROM` | `timestamp(6)` |  | [ADEMPIERE.AD_REF_LIST.VALIDFROM](../../../source/data-model/ad/ad_ref_list.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  | [ADEMPIERE.AD_REF_LIST.VALIDTO](../../../source/data-model/ad/ad_ref_list.md) | `latest."validto"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_REF_LIST.ENTITYTYPE](../../../source/data-model/ad/ad_ref_list.md) | `latest."entitytype"` |
| `AD_REF_LIST_UU` | `varchar` |  | [ADEMPIERE.AD_REF_LIST.AD_REF_LIST_UU](../../../source/data-model/ad/ad_ref_list.md) | `latest."ad_ref_list_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_REF_LIST_ID` | unique | primary-key | the source's primary key |
| `AD_REF_LIST_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key AD_REFLIST_CLIENT |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key AD_REFLIST_ORG |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `AD_REFERENCE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_REFERENCE_ID` | relationships → ADEMPIERE__AD_REFERENCE."AD_REFERENCE_ID" | foreign-key | foreign key AD_REFERENCE_REFLIST |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADREFLIST |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_REF_LIST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_REF_LIST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_REF_LIST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_REF_LIST_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    "AD_REFERENCE_ID",
    "VALIDFROM",
    "VALIDTO",
    "ENTITYTYPE",
    "AD_REF_LIST_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
