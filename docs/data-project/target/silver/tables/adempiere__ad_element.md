---
title: "ADEMPIERE__AD_ELEMENT"
order: 235
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.66839a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_ELEMENT

The silver table `silver_ADEMPIERE.AD_ELEMENT` holds the source table `ADEMPIERE.AD_ELEMENT` cleaned and typed for use: 20 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ELEMENT](../../../source/data-model/ad/ad_element.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ELEMENT` |
| Relation | `silver_ADEMPIERE.AD_ELEMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ELEMENT.sql` |
| Materialized | table |
| Key | AD_ELEMENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_ELEMENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_ELEMENT.AD_ELEMENT_ID](../../../source/data-model/ad/ad_element.md) | `latest."ad_element_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_ELEMENT.AD_CLIENT_ID](../../../source/data-model/ad/ad_element.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_ELEMENT.AD_ORG_ID](../../../source/data-model/ad/ad_element.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_ELEMENT.ISACTIVE](../../../source/data-model/ad/ad_element.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ELEMENT.CREATED](../../../source/data-model/ad/ad_element.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ELEMENT.CREATEDBY](../../../source/data-model/ad/ad_element.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ELEMENT.UPDATED](../../../source/data-model/ad/ad_element.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ELEMENT.UPDATEDBY](../../../source/data-model/ad/ad_element.md) | `latest."updatedby"` |
| `COLUMNNAME` | `varchar` | not_null | [ADEMPIERE.AD_ELEMENT.COLUMNNAME](../../../source/data-model/ad/ad_element.md) | `latest."columnname"` |
| `ENTITYTYPE` | `varchar` | not_null, relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | [ADEMPIERE.AD_ELEMENT.ENTITYTYPE](../../../source/data-model/ad/ad_element.md) | `latest."entitytype"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.AD_ELEMENT.NAME](../../../source/data-model/ad/ad_element.md) | `latest."name"` |
| `PRINTNAME` | `varchar` | not_null | [ADEMPIERE.AD_ELEMENT.PRINTNAME](../../../source/data-model/ad/ad_element.md) | `latest."printname"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_ELEMENT.DESCRIPTION](../../../source/data-model/ad/ad_element.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.AD_ELEMENT.HELP](../../../source/data-model/ad/ad_element.md) | `latest."help"` |
| `PO_NAME` | `varchar` |  | [ADEMPIERE.AD_ELEMENT.PO_NAME](../../../source/data-model/ad/ad_element.md) | `latest."po_name"` |
| `PO_PRINTNAME` | `varchar` |  | [ADEMPIERE.AD_ELEMENT.PO_PRINTNAME](../../../source/data-model/ad/ad_element.md) | `latest."po_printname"` |
| `PO_DESCRIPTION` | `varchar` |  | [ADEMPIERE.AD_ELEMENT.PO_DESCRIPTION](../../../source/data-model/ad/ad_element.md) | `latest."po_description"` |
| `PO_HELP` | `varchar` |  | [ADEMPIERE.AD_ELEMENT.PO_HELP](../../../source/data-model/ad/ad_element.md) | `latest."po_help"` |
| `AD_ELEMENT_UU` | `varchar` |  | [ADEMPIERE.AD_ELEMENT.AD_ELEMENT_UU](../../../source/data-model/ad/ad_element.md) | `latest."ad_element_uu"` |
| `PLACEHOLDER` | `varchar` |  | [ADEMPIERE.AD_ELEMENT.PLACEHOLDER](../../../source/data-model/ad/ad_element.md) | `latest."placeholder"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ELEMENT_ID` | unique | primary-key | the source's primary key |
| `AD_ELEMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `COLUMNNAME` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | not_null | not-null | the source column is NOT NULL |
| `ENTITYTYPE` | relationships → ADEMPIERE__AD_ENTITYTYPE."ENTITYTYPE" | foreign-key | foreign key ENTITYT_ADELEMENT |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `PRINTNAME` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ELEMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ELEMENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_ELEMENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_ELEMENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "COLUMNNAME",
    "ENTITYTYPE",
    "NAME",
    "PRINTNAME",
    "DESCRIPTION",
    "HELP",
    "PO_NAME",
    "PO_PRINTNAME",
    "PO_DESCRIPTION",
    "PO_HELP",
    "AD_ELEMENT_UU",
    "PLACEHOLDER",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
