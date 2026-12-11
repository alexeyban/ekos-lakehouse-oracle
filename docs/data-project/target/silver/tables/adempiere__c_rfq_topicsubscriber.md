---
title: "ADEMPIERE__C_RFQ_TOPICSUBSCRIBER"
order: 704
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.65db1a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_RFQ_TOPICSUBSCRIBER

|  |  |
|---|---|
| Source | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_RFQ_TOPICSUBSCRIBER` |
| Relation | `silver_ADEMPIERE.C_RFQ_TOPICSUBSCRIBER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_RFQ_TOPICSUBSCRIBER.sql` |
| Materialized | table |
| Key | C_RFQ_TOPICSUBSCRIBER_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_RFQ_TOPICSUBSCRIBER_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.C_RFQ_TOPICSUBSCRIBER_ID](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."c_rfq_topicsubscriber_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.AD_CLIENT_ID](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.AD_ORG_ID](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.ISACTIVE](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.CREATED](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.CREATEDBY](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.UPDATED](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.UPDATEDBY](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."updatedby"` |
| `C_RFQ_TOPIC_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_RFQ_TOPIC."C_RFQ_TOPIC_ID" | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.C_RFQ_TOPIC_ID](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."c_rfq_topic_id"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.C_BPARTNER_ID](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."c_bpartner_location_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.AD_USER_ID](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."ad_user_id"` |
| `SUBSCRIBEDATE` | `timestamp(6)` |  |  | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.SUBSCRIBEDATE](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."subscribedate"` |
| `OPTOUTDATE` | `timestamp(6)` |  |  | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.OPTOUTDATE](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."optoutdate"` |
| `C_RFQ_TOPICSUBSCRIBER_UU` | `varchar` |  |  | [ADEMPIERE.C_RFQ_TOPICSUBSCRIBER.C_RFQ_TOPICSUBSCRIBER_UU](../../../source/tables/adempiere.c_rfq_topicsubscriber.md) | `latest."c_rfq_topicsubscriber_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_RFQ_TOPICSUBSCRIBER_ID` | unique | primary-key | the source's primary key | — |
| `C_RFQ_TOPICSUBSCRIBER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_RFQ_TOPIC_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_RFQ_TOPIC_ID` | relationships → ADEMPIERE__C_RFQ_TOPIC."C_RFQ_TOPIC_ID" | foreign-key | foreign key C_RFQTOPIC_SUBSCRIBER | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CRFQTOPICSUBR | — |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPARTNERLOC_CRFQTOPICSUBR | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ARFQTOPICSUBCR | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_RFQ_TOPICSUBSCRIBER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_RFQ_TOPICSUBSCRIBER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_RFQ_TOPICSUBSCRIBER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_RFQ_TOPICSUBSCRIBER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_RFQ_TOPIC_ID",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "AD_USER_ID",
    "SUBSCRIBEDATE",
    "OPTOUTDATE",
    "C_RFQ_TOPICSUBSCRIBER_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
