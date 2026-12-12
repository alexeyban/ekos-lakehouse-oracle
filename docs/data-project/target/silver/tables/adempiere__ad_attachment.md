---
title: "ADEMPIERE__AD_ATTACHMENT"
order: 205
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.cca45a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_ATTACHMENT

The silver table `silver_ADEMPIERE.AD_ATTACHMENT` holds the source table `ADEMPIERE.AD_ATTACHMENT` cleaned and typed for use: 16 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_ATTACHMENT](../../../source/data-model/ad/ad_attachment.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_ATTACHMENT` |
| Relation | `silver_ADEMPIERE.AD_ATTACHMENT` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_ATTACHMENT.sql` |
| Materialized | table |
| Key | AD_ATTACHMENT_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_ATTACHMENT_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_ATTACHMENT.AD_ATTACHMENT_ID](../../../source/data-model/ad/ad_attachment.md) | `latest."ad_attachment_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_ATTACHMENT.AD_CLIENT_ID](../../../source/data-model/ad/ad_attachment.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_ATTACHMENT.AD_ORG_ID](../../../source/data-model/ad/ad_attachment.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_ATTACHMENT.ISACTIVE](../../../source/data-model/ad/ad_attachment.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ATTACHMENT.CREATED](../../../source/data-model/ad/ad_attachment.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ATTACHMENT.CREATEDBY](../../../source/data-model/ad/ad_attachment.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_ATTACHMENT.UPDATED](../../../source/data-model/ad/ad_attachment.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_ATTACHMENT.UPDATEDBY](../../../source/data-model/ad/ad_attachment.md) | `latest."updatedby"` |
| `AD_TABLE_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | [ADEMPIERE.AD_ATTACHMENT.AD_TABLE_ID](../../../source/data-model/ad/ad_attachment.md) | `latest."ad_table_id"` |
| `RECORD_ID` | `bigint` |  | [ADEMPIERE.AD_ATTACHMENT.RECORD_ID](../../../source/data-model/ad/ad_attachment.md) | `latest."record_id"` |
| `TITLE` | `varchar` | not_null, accepted values `.` None, `laf` List in Attachment File, `xml` List in XML, `zip` List in ZIP file | [ADEMPIERE.AD_ATTACHMENT.TITLE](../../../source/data-model/ad/ad_attachment.md) | `latest."title"` |
| `BINARYDATA` | `varbinary` |  | [ADEMPIERE.AD_ATTACHMENT.BINARYDATA](../../../source/data-model/ad/ad_attachment.md) | `latest."binarydata"` |
| `TEXTMSG` | `varchar` |  | [ADEMPIERE.AD_ATTACHMENT.TEXTMSG](../../../source/data-model/ad/ad_attachment.md) | `latest."textmsg"` |
| `AD_ATTACHMENT_UU` | `varchar` |  | [ADEMPIERE.AD_ATTACHMENT.AD_ATTACHMENT_UU](../../../source/data-model/ad/ad_attachment.md) | `latest."ad_attachment_uu"` |
| `AD_STORAGEPROVIDER_ID` | `bigint` | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID" | [ADEMPIERE.AD_ATTACHMENT.AD_STORAGEPROVIDER_ID](../../../source/data-model/ad/ad_attachment.md) | `latest."ad_storageprovider_id"` |
| `RECORD_UU` | `varchar` |  | [ADEMPIERE.AD_ATTACHMENT.RECORD_UU](../../../source/data-model/ad/ad_attachment.md) | `latest."record_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_ATTACHMENT_ID` | unique | primary-key | the source's primary key |
| `AD_ATTACHMENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_TABLE_ID` | relationships → ADEMPIERE__AD_TABLE."AD_TABLE_ID" | foreign-key | foreign key ADTABLE_ADATTACHMENT |
| `TITLE` | not_null | not-null | the source column is NOT NULL |
| `TITLE` | accepted values `.` None, `laf` List in Attachment File, `xml` List in XML, `zip` List in ZIP file | code-list | the application model's list (code-declared; the dictionary can add values) |
| `AD_STORAGEPROVIDER_ID` | relationships → ADEMPIERE__AD_STORAGEPROVIDER."AD_STORAGEPROVIDER_ID" | foreign-key | foreign key ADSTORAGEPROVIDER_ADATTACHMENT |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_ATTACHMENT') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_ATTACHMENT') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_ATTACHMENT_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_ATTACHMENT_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_TABLE_ID",
    "RECORD_ID",
    "TITLE",
    "BINARYDATA",
    "TEXTMSG",
    "AD_ATTACHMENT_UU",
    "AD_STORAGEPROVIDER_ID",
    "RECORD_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
