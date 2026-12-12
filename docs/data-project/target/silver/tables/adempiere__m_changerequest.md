---
title: "ADEMPIERE__M_CHANGEREQUEST"
order: 819
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.54c5c7
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__M_CHANGEREQUEST

The silver table `silver_ADEMPIERE.M_CHANGEREQUEST` holds the source table `ADEMPIERE.M_CHANGEREQUEST` cleaned and typed for use: 19 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

Change Request

|  |  |
|---|---|
| Source | [ADEMPIERE.M_CHANGEREQUEST](../../../source/data-model/m/m_changerequest.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_CHANGEREQUEST` |
| Relation | `silver_ADEMPIERE.M_CHANGEREQUEST` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_CHANGEREQUEST.sql` |
| Materialized | table |
| Key | M_CHANGEREQUEST_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `M_CHANGEREQUEST_ID` | `bigint` | unique, not_null | [ADEMPIERE.M_CHANGEREQUEST.M_CHANGEREQUEST_ID](../../../source/data-model/m/m_changerequest.md) | `latest."m_changerequest_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.M_CHANGEREQUEST.AD_CLIENT_ID](../../../source/data-model/m/m_changerequest.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.M_CHANGEREQUEST.AD_ORG_ID](../../../source/data-model/m/m_changerequest.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.M_CHANGEREQUEST.ISACTIVE](../../../source/data-model/m/m_changerequest.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_CHANGEREQUEST.CREATED](../../../source/data-model/m/m_changerequest.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.M_CHANGEREQUEST.CREATEDBY](../../../source/data-model/m/m_changerequest.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.M_CHANGEREQUEST.UPDATED](../../../source/data-model/m/m_changerequest.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.M_CHANGEREQUEST.UPDATEDBY](../../../source/data-model/m/m_changerequest.md) | `latest."updatedby"` |
| `M_CHANGENOTICE_ID` | `bigint` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | [ADEMPIERE.M_CHANGEREQUEST.M_CHANGENOTICE_ID](../../../source/data-model/m/m_changerequest.md) | `latest."m_changenotice_id"` |
| `DOCUMENTNO` | `varchar` | not_null | [ADEMPIERE.M_CHANGEREQUEST.DOCUMENTNO](../../../source/data-model/m/m_changerequest.md) | `latest."documentno"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.M_CHANGEREQUEST.NAME](../../../source/data-model/m/m_changerequest.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.M_CHANGEREQUEST.DESCRIPTION](../../../source/data-model/m/m_changerequest.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.M_CHANGEREQUEST.HELP](../../../source/data-model/m/m_changerequest.md) | `latest."help"` |
| `DETAILINFO` | `varchar` |  | [ADEMPIERE.M_CHANGEREQUEST.DETAILINFO](../../../source/data-model/m/m_changerequest.md) | `latest."detailinfo"` |
| `M_FIXCHANGENOTICE_ID` | `bigint` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | [ADEMPIERE.M_CHANGEREQUEST.M_FIXCHANGENOTICE_ID](../../../source/data-model/m/m_changerequest.md) | `latest."m_fixchangenotice_id"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.M_CHANGEREQUEST.PROCESSED](../../../source/data-model/m/m_changerequest.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.M_CHANGEREQUEST.ISAPPROVED](../../../source/data-model/m/m_changerequest.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PP_PRODUCT_BOM_ID` | `bigint` | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | [ADEMPIERE.M_CHANGEREQUEST.PP_PRODUCT_BOM_ID](../../../source/data-model/m/m_changerequest.md) | `latest."pp_product_bom_id"` |
| `M_CHANGEREQUEST_UU` | `varchar` |  | [ADEMPIERE.M_CHANGEREQUEST.M_CHANGEREQUEST_UU](../../../source/data-model/m/m_changerequest.md) | `latest."m_changerequest_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `M_CHANGEREQUEST_ID` | unique | primary-key | the source's primary key |
| `M_CHANGEREQUEST_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `M_CHANGENOTICE_ID` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | foreign-key | foreign key MCN_MCR |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `M_FIXCHANGENOTICE_ID` | relationships → ADEMPIERE__M_CHANGENOTICE."M_CHANGENOTICE_ID" | foreign-key | foreign key MFIXCHANGENOTICE_MCHANGEREQUES |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `PP_PRODUCT_BOM_ID` | relationships → ADEMPIERE__PP_PRODUCT_BOM."PP_PRODUCT_BOM_ID" | foreign-key | foreign key PPPRODUCTBOM_MCHANGEREQUEST |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_CHANGEREQUEST') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_CHANGEREQUEST') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "M_CHANGEREQUEST_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "M_CHANGEREQUEST_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "M_CHANGENOTICE_ID",
    "DOCUMENTNO",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "DETAILINFO",
    "M_FIXCHANGENOTICE_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "PP_PRODUCT_BOM_ID",
    "M_CHANGEREQUEST_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
