---
title: "ADEMPIERE__B_TOPIC"
order: 505
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.155b63
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__B_TOPIC

|  |  |
|---|---|
| Source | [ADEMPIERE.B_TOPIC](../../../source/tables/adempiere.b_topic.md) |
| Bronze | `bronze_idem_ADEMPIERE.B_TOPIC` |
| Relation | `silver_ADEMPIERE.B_TOPIC` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__B_TOPIC.sql` |
| Materialized | table |
| Key | B_TOPIC_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `B_TOPIC_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.B_TOPIC.B_TOPIC_ID](../../../source/tables/adempiere.b_topic.md) | `latest."b_topic_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.B_TOPIC.AD_CLIENT_ID](../../../source/tables/adempiere.b_topic.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.B_TOPIC.AD_ORG_ID](../../../source/tables/adempiere.b_topic.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.B_TOPIC.ISACTIVE](../../../source/tables/adempiere.b_topic.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.B_TOPIC.CREATED](../../../source/tables/adempiere.b_topic.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.B_TOPIC.CREATEDBY](../../../source/tables/adempiere.b_topic.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.B_TOPIC.UPDATED](../../../source/tables/adempiere.b_topic.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.B_TOPIC.UPDATEDBY](../../../source/tables/adempiere.b_topic.md) | `latest."updatedby"` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.B_TOPIC.DOCUMENTNO](../../../source/tables/adempiere.b_topic.md) | `latest."documentno"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.B_TOPIC.NAME](../../../source/tables/adempiere.b_topic.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.B_TOPIC.DESCRIPTION](../../../source/tables/adempiere.b_topic.md) | `latest."description"` |
| `TEXTMSG` | `varchar` |  |  | [ADEMPIERE.B_TOPIC.TEXTMSG](../../../source/tables/adempiere.b_topic.md) | `latest."textmsg"` |
| `TOPICSTATUS` | `varchar` |  | not_null | [ADEMPIERE.B_TOPIC.TOPICSTATUS](../../../source/tables/adempiere.b_topic.md) | `latest."topicstatus"` |
| `TOPICACTION` | `varchar` |  | not_null | [ADEMPIERE.B_TOPIC.TOPICACTION](../../../source/tables/adempiere.b_topic.md) | `latest."topicaction"` |
| `ISPUBLISHED` | `boolean` |  | not_null | [ADEMPIERE.B_TOPIC.ISPUBLISHED](../../../source/tables/adempiere.b_topic.md) | `CASE latest."ispublished" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TEXTDETAILS` | `varchar` |  |  | [ADEMPIERE.B_TOPIC.TEXTDETAILS](../../../source/tables/adempiere.b_topic.md) | `latest."textdetails"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.B_TOPIC.PROCESSING](../../../source/tables/adempiere.b_topic.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.B_TOPIC.PROCESSED](../../../source/tables/adempiere.b_topic.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `B_TOPICTYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__B_TOPICTYPE."B_TOPICTYPE_ID" | [ADEMPIERE.B_TOPIC.B_TOPICTYPE_ID](../../../source/tables/adempiere.b_topic.md) | `latest."b_topictype_id"` |
| `B_TOPICCATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__B_TOPICCATEGORY."B_TOPICCATEGORY_ID" | [ADEMPIERE.B_TOPIC.B_TOPICCATEGORY_ID](../../../source/tables/adempiere.b_topic.md) | `latest."b_topiccategory_id"` |
| `DECISIONDATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.B_TOPIC.DECISIONDATE](../../../source/tables/adempiere.b_topic.md) | `latest."decisiondate"` |
| `B_TOPIC_UU` | `varchar` |  |  | [ADEMPIERE.B_TOPIC.B_TOPIC_UU](../../../source/tables/adempiere.b_topic.md) | `latest."b_topic_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `B_TOPIC_ID` | unique | primary-key | the source's primary key | — |
| `B_TOPIC_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `TOPICSTATUS` | not_null | not-null | the source column is NOT NULL | — |
| `TOPICACTION` | not_null | not-null | the source column is NOT NULL | — |
| `ISPUBLISHED` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `B_TOPICTYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `B_TOPICTYPE_ID` | relationships → ADEMPIERE__B_TOPICTYPE."B_TOPICTYPE_ID" | foreign-key | foreign key BTOPICTYPE_BTOPIC | — |
| `B_TOPICCATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `B_TOPICCATEGORY_ID` | relationships → ADEMPIERE__B_TOPICCATEGORY."B_TOPICCATEGORY_ID" | foreign-key | foreign key BTOPICCATEGORY_BTOPIC | — |
| `DECISIONDATE` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='B_TOPIC') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'B_TOPIC') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "B_TOPIC_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "B_TOPIC_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "NAME",
    "DESCRIPTION",
    "TEXTMSG",
    "TOPICSTATUS",
    "TOPICACTION",
    case "ISPUBLISHED" when 'Y' then true when 'N' then false end as "ISPUBLISHED",
    "TEXTDETAILS",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "B_TOPICTYPE_ID",
    "B_TOPICCATEGORY_ID",
    "DECISIONDATE",
    "B_TOPIC_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
