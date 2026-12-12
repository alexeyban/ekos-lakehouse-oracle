---
title: "ADEMPIERE__CM_TEMPLATE"
order: 539
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.e2f97f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__CM_TEMPLATE

The silver table `silver_ADEMPIERE.CM_TEMPLATE` holds the source table `ADEMPIERE.CM_TEMPLATE` cleaned and typed for use: 22 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.CM_TEMPLATE](../../../source/data-model/cm/cm_template.md) |
| Bronze | `bronze_idem_ADEMPIERE.CM_TEMPLATE` |
| Relation | `silver_ADEMPIERE.CM_TEMPLATE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__CM_TEMPLATE.sql` |
| Materialized | table |
| Key | CM_TEMPLATE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `CM_TEMPLATE_ID` | `bigint` | unique, not_null | [ADEMPIERE.CM_TEMPLATE.CM_TEMPLATE_ID](../../../source/data-model/cm/cm_template.md) | `latest."cm_template_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.CM_TEMPLATE.AD_CLIENT_ID](../../../source/data-model/cm/cm_template.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.CM_TEMPLATE.AD_ORG_ID](../../../source/data-model/cm/cm_template.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.CM_TEMPLATE.ISACTIVE](../../../source/data-model/cm/cm_template.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_TEMPLATE.CREATED](../../../source/data-model/cm/cm_template.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_TEMPLATE.CREATEDBY](../../../source/data-model/cm/cm_template.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.CM_TEMPLATE.UPDATED](../../../source/data-model/cm/cm_template.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.CM_TEMPLATE.UPDATEDBY](../../../source/data-model/cm/cm_template.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.CM_TEMPLATE.NAME](../../../source/data-model/cm/cm_template.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.CM_TEMPLATE.DESCRIPTION](../../../source/data-model/cm/cm_template.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.CM_TEMPLATE.HELP](../../../source/data-model/cm/cm_template.md) | `latest."help"` |
| `CM_WEBPROJECT_ID` | `bigint` | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | [ADEMPIERE.CM_TEMPLATE.CM_WEBPROJECT_ID](../../../source/data-model/cm/cm_template.md) | `latest."cm_webproject_id"` |
| `VALUE` | `varchar` | not_null | [ADEMPIERE.CM_TEMPLATE.VALUE](../../../source/data-model/cm/cm_template.md) | `latest."value"` |
| `ISINCLUDE` | `boolean` | not_null | [ADEMPIERE.CM_TEMPLATE.ISINCLUDE](../../../source/data-model/cm/cm_template.md) | `CASE latest."isinclude" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISUSEAD` | `boolean` | not_null | [ADEMPIERE.CM_TEMPLATE.ISUSEAD](../../../source/data-model/cm/cm_template.md) | `CASE latest."isusead" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISNEWS` | `boolean` | not_null | [ADEMPIERE.CM_TEMPLATE.ISNEWS](../../../source/data-model/cm/cm_template.md) | `CASE latest."isnews" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ELEMENTS` | `varchar` |  | [ADEMPIERE.CM_TEMPLATE.ELEMENTS](../../../source/data-model/cm/cm_template.md) | `latest."elements"` |
| `TEMPLATEXST` | `varchar` |  | [ADEMPIERE.CM_TEMPLATE.TEMPLATEXST](../../../source/data-model/cm/cm_template.md) | `latest."templatexst"` |
| `ISSUMMARY` | `varchar` | not_null | [ADEMPIERE.CM_TEMPLATE.ISSUMMARY](../../../source/data-model/cm/cm_template.md) | `latest."issummary"` |
| `ISVALID` | `varchar` | not_null | [ADEMPIERE.CM_TEMPLATE.ISVALID](../../../source/data-model/cm/cm_template.md) | `latest."isvalid"` |
| `PROCESSING` | `varchar` |  | [ADEMPIERE.CM_TEMPLATE.PROCESSING](../../../source/data-model/cm/cm_template.md) | `latest."processing"` |
| `CM_TEMPLATE_UU` | `varchar` |  | [ADEMPIERE.CM_TEMPLATE.CM_TEMPLATE_UU](../../../source/data-model/cm/cm_template.md) | `latest."cm_template_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `CM_TEMPLATE_ID` | unique | primary-key | the source's primary key |
| `CM_TEMPLATE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `CM_WEBPROJECT_ID` | relationships → ADEMPIERE__CM_WEBPROJECT."CM_WEBPROJECT_ID" | foreign-key | foreign key CMWEBPROJECT_CMTEMPLATE |
| `VALUE` | not_null | not-null | the source column is NOT NULL |
| `ISINCLUDE` | not_null | not-null | the source column is NOT NULL |
| `ISUSEAD` | not_null | not-null | the source column is NOT NULL |
| `ISNEWS` | not_null | not-null | the source column is NOT NULL |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL |
| `ISVALID` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='CM_TEMPLATE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'CM_TEMPLATE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "CM_TEMPLATE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "CM_TEMPLATE_ID",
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
    "CM_WEBPROJECT_ID",
    "VALUE",
    case "ISINCLUDE" when 'Y' then true when 'N' then false end as "ISINCLUDE",
    case "ISUSEAD" when 'Y' then true when 'N' then false end as "ISUSEAD",
    case "ISNEWS" when 'Y' then true when 'N' then false end as "ISNEWS",
    "ELEMENTS",
    "TEMPLATEXST",
    "ISSUMMARY",
    "ISVALID",
    "PROCESSING",
    "CM_TEMPLATE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
