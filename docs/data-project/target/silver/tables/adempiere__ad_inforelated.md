---
title: "ADEMPIERE__AD_INFORELATED"
order: 258
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.746708
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__AD_INFORELATED

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_INFORELATED](../../../source/tables/adempiere.ad_inforelated.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_INFORELATED` |
| Relation | `silver_ADEMPIERE.AD_INFORELATED` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_INFORELATED.sql` |
| Materialized | table |
| Key | AD_INFORELATED_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `AD_INFORELATED_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.AD_INFORELATED.AD_INFORELATED_ID](../../../source/tables/adempiere.ad_inforelated.md) | `latest."ad_inforelated_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.AD_INFORELATED.AD_CLIENT_ID](../../../source/tables/adempiere.ad_inforelated.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.AD_INFORELATED.AD_ORG_ID](../../../source/tables/adempiere.ad_inforelated.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.AD_INFORELATED.ISACTIVE](../../../source/tables/adempiere.ad_inforelated.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_INFORELATED.CREATED](../../../source/tables/adempiere.ad_inforelated.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_INFORELATED.CREATEDBY](../../../source/tables/adempiere.ad_inforelated.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.AD_INFORELATED.UPDATED](../../../source/tables/adempiere.ad_inforelated.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_INFORELATED.UPDATEDBY](../../../source/tables/adempiere.ad_inforelated.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.AD_INFORELATED.NAME](../../../source/tables/adempiere.ad_inforelated.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.AD_INFORELATED.DESCRIPTION](../../../source/tables/adempiere.ad_inforelated.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.AD_INFORELATED.HELP](../../../source/tables/adempiere.ad_inforelated.md) | `latest."help"` |
| `AD_INFOWINDOW_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_INFORELATED.AD_INFOWINDOW_ID](../../../source/tables/adempiere.ad_inforelated.md) | `latest."ad_infowindow_id"` |
| `SEQNO` | `bigint` |  | not_null | [ADEMPIERE.AD_INFORELATED.SEQNO](../../../source/tables/adempiere.ad_inforelated.md) | `latest."seqno"` |
| `RELATEDINFO_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | [ADEMPIERE.AD_INFORELATED.RELATEDINFO_ID](../../../source/tables/adempiere.ad_inforelated.md) | `latest."relatedinfo_id"` |
| `RELATEDCOLUMN_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID" | [ADEMPIERE.AD_INFORELATED.RELATEDCOLUMN_ID](../../../source/tables/adempiere.ad_inforelated.md) | `latest."relatedcolumn_id"` |
| `AD_INFORELATED_UU` | `varchar` |  |  | [ADEMPIERE.AD_INFORELATED.AD_INFORELATED_UU](../../../source/tables/adempiere.ad_inforelated.md) | `latest."ad_inforelated_uu"` |
| `PARENTRELATEDCOLUMN_ID` | `bigint` |  | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID" | [ADEMPIERE.AD_INFORELATED.PARENTRELATEDCOLUMN_ID](../../../source/tables/adempiere.ad_inforelated.md) | `latest."parentrelatedcolumn_id"` |
| `ENTITYTYPE` | `varchar` |  | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_INFORELATED.ENTITYTYPE](../../../source/tables/adempiere.ad_inforelated.md) | `latest."entitytype"` |
| `DISPLAYLOGIC` | `varchar` |  |  | [ADEMPIERE.AD_INFORELATED.DISPLAYLOGIC](../../../source/tables/adempiere.ad_inforelated.md) | `latest."displaylogic"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `AD_INFORELATED_ID` | unique | primary-key | the source's primary key | — |
| `AD_INFORELATED_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_ADINFORELATED | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_ADINFORELATED | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_ADINFORELATED | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_ADINFORELATED | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `AD_INFOWINDOW_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_INFOWINDOW_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key ADINFOWINDOW_ADINFORELATED | — |
| `SEQNO` | not_null | not-null | the source column is NOT NULL | — |
| `RELATEDINFO_ID` | not_null | not-null | the source column is NOT NULL | — |
| `RELATEDINFO_ID` | relationships → ADEMPIERE__AD_INFOWINDOW."AD_INFOWINDOW_ID" | foreign-key | foreign key RELATEDINFO_ADINFORELATED | — |
| `RELATEDCOLUMN_ID` | not_null | not-null | the source column is NOT NULL | — |
| `RELATEDCOLUMN_ID` | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID" | foreign-key | foreign key RELATEDCOLUMN_ADINFORELATED | — |
| `PARENTRELATEDCOLUMN_ID` | relationships → ADEMPIERE__AD_INFOCOLUMN."AD_INFOCOLUMN_ID" | foreign-key | foreign key PARENTRELATEDCOLUMN_ADINFORELA | — |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYTYPE_ADINFORELATED | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_INFORELATED') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_INFORELATED') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_INFORELATED_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_INFORELATED_ID",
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
    "AD_INFOWINDOW_ID",
    "SEQNO",
    "RELATEDINFO_ID",
    "RELATEDCOLUMN_ID",
    "AD_INFORELATED_UU",
    "PARENTRELATEDCOLUMN_ID",
    "ENTITYTYPE",
    "DISPLAYLOGIC",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
