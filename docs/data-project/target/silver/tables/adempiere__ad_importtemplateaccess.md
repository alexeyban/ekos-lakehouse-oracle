---
title: "ADEMPIERE__AD_IMPORTTEMPLATEACCESS"
order: 253
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.c97ddd
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_IMPORTTEMPLATEACCESS

The silver table `silver_ADEMPIERE.AD_IMPORTTEMPLATEACCESS` holds the source table `ADEMPIERE.AD_IMPORTTEMPLATEACCESS` cleaned and typed for use: 14 column(s) checked by 10 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS](../../../source/data-model/ad/ad_importtemplateaccess.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_IMPORTTEMPLATEACCESS` |
| Relation | `silver_ADEMPIERE.AD_IMPORTTEMPLATEACCESS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_IMPORTTEMPLATEACCESS.sql` |
| Materialized | table |
| Key | AD_IMPORTTEMPLATEACCESS_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.AD_CLIENT_ID](../../../source/data-model/ad/ad_importtemplateaccess.md) | `latest."ad_client_id"` |
| `AD_IMPORTTEMPLATEACCESS_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.AD_IMPORTTEMPLATEACCESS_ID](../../../source/data-model/ad/ad_importtemplateaccess.md) | `latest."ad_importtemplateaccess_id"` |
| `AD_IMPORTTEMPLATEACCESS_UU` | `varchar` |  | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.AD_IMPORTTEMPLATEACCESS_UU](../../../source/data-model/ad/ad_importtemplateaccess.md) | `latest."ad_importtemplateaccess_uu"` |
| `AD_IMPORTTEMPLATE_ID` | `bigint` | relationships → ADEMPIERE__AD_IMPORTTEMPLATE."AD_IMPORTTEMPLATE_ID" | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.AD_IMPORTTEMPLATE_ID](../../../source/data-model/ad/ad_importtemplateaccess.md) | `latest."ad_importtemplate_id"` |
| `AD_ORG_ID` | `bigint` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.AD_ORG_ID](../../../source/data-model/ad/ad_importtemplateaccess.md) | `latest."ad_org_id"` |
| `AD_ROLE_ID` | `bigint` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.AD_ROLE_ID](../../../source/data-model/ad/ad_importtemplateaccess.md) | `latest."ad_role_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.CREATED](../../../source/data-model/ad/ad_importtemplateaccess.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.CREATEDBY](../../../source/data-model/ad/ad_importtemplateaccess.md) | `latest."createdby"` |
| `ISACTIVE` | `boolean` |  | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.ISACTIVE](../../../source/data-model/ad/ad_importtemplateaccess.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISALLOWINSERT` | `boolean` |  | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.ISALLOWINSERT](../../../source/data-model/ad/ad_importtemplateaccess.md) | `CASE latest."isallowinsert" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISALLOWMERGE` | `boolean` |  | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.ISALLOWMERGE](../../../source/data-model/ad/ad_importtemplateaccess.md) | `CASE latest."isallowmerge" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISALLOWUPDATE` | `boolean` |  | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.ISALLOWUPDATE](../../../source/data-model/ad/ad_importtemplateaccess.md) | `CASE latest."isallowupdate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.UPDATED](../../../source/data-model/ad/ad_importtemplateaccess.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_IMPORTTEMPLATEACCESS.UPDATEDBY](../../../source/data-model/ad/ad_importtemplateaccess.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADIMPORTTEMPLATEACCES |
| `AD_IMPORTTEMPLATEACCESS_ID` | unique | primary-key | the source's primary key |
| `AD_IMPORTTEMPLATEACCESS_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_IMPORTTEMPLATE_ID` | relationships → ADEMPIERE__AD_IMPORTTEMPLATE."AD_IMPORTTEMPLATE_ID" | foreign-key | foreign key ADIMPORTTEMPLATE_ADIMPORTTEMPL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADIMPORTTEMPLATEACCESS |
| `AD_ROLE_ID` | relationships → ADEMPIERE__AD_ROLE."AD_ROLE_ID" | foreign-key | foreign key ADROLE_ADIMPORTTEMPLATEACCESS |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADIMPORTTEMPLATEACCE |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADIMPORTTEMPLATEACCE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_IMPORTTEMPLATEACCESS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_IMPORTTEMPLATEACCESS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_IMPORTTEMPLATEACCESS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_IMPORTTEMPLATEACCESS_ID",
    "AD_IMPORTTEMPLATEACCESS_UU",
    "AD_IMPORTTEMPLATE_ID",
    "AD_ORG_ID",
    "AD_ROLE_ID",
    "CREATED",
    "CREATEDBY",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISALLOWINSERT" when 'Y' then true when 'N' then false end as "ISALLOWINSERT",
    case "ISALLOWMERGE" when 'Y' then true when 'N' then false end as "ISALLOWMERGE",
    case "ISALLOWUPDATE" when 'Y' then true when 'N' then false end as "ISALLOWUPDATE",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
