---
title: "ADEMPIERE__B_OFFER"
order: 502
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.5db0a5
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__B_OFFER

The silver table `silver_ADEMPIERE.B_OFFER` holds the source table `ADEMPIERE.B_OFFER` cleaned and typed for use: 16 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.B_OFFER](../../../source/data-model/b/b_offer.md) |
| Bronze | `bronze_idem_ADEMPIERE.B_OFFER` |
| Relation | `silver_ADEMPIERE.B_OFFER` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__B_OFFER.sql` |
| Materialized | table |
| Key | B_OFFER_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `B_OFFER_ID` | `bigint` | unique, not_null | [ADEMPIERE.B_OFFER.B_OFFER_ID](../../../source/data-model/b/b_offer.md) | `latest."b_offer_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.B_OFFER.AD_CLIENT_ID](../../../source/data-model/b/b_offer.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.B_OFFER.AD_ORG_ID](../../../source/data-model/b/b_offer.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.B_OFFER.ISACTIVE](../../../source/data-model/b/b_offer.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.B_OFFER.CREATED](../../../source/data-model/b/b_offer.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.B_OFFER.CREATEDBY](../../../source/data-model/b/b_offer.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.B_OFFER.UPDATED](../../../source/data-model/b/b_offer.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.B_OFFER.UPDATEDBY](../../../source/data-model/b/b_offer.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.B_OFFER.NAME](../../../source/data-model/b/b_offer.md) | `latest."name"` |
| `B_TOPIC_ID` | `bigint` | not_null, relationships → ADEMPIERE__B_TOPIC."B_TOPIC_ID" | [ADEMPIERE.B_OFFER.B_TOPIC_ID](../../../source/data-model/b/b_offer.md) | `latest."b_topic_id"` |
| `AD_USER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID", relationships → ADEMPIERE__B_SELLER."AD_USER_ID" | [ADEMPIERE.B_OFFER.AD_USER_ID](../../../source/data-model/b/b_offer.md) | `latest."ad_user_id"` |
| `ISWILLINGTOCOMMIT` | `boolean` | not_null | [ADEMPIERE.B_OFFER.ISWILLINGTOCOMMIT](../../../source/data-model/b/b_offer.md) | `CASE latest."iswillingtocommit" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `B_SELLERFUNDS_ID` | `bigint` | not_null, relationships → ADEMPIERE__B_SELLERFUNDS."B_SELLERFUNDS_ID" | [ADEMPIERE.B_OFFER.B_SELLERFUNDS_ID](../../../source/data-model/b/b_offer.md) | `latest."b_sellerfunds_id"` |
| `TEXTMSG` | `varchar` |  | [ADEMPIERE.B_OFFER.TEXTMSG](../../../source/data-model/b/b_offer.md) | `latest."textmsg"` |
| `PRIVATENOTE` | `varchar` |  | [ADEMPIERE.B_OFFER.PRIVATENOTE](../../../source/data-model/b/b_offer.md) | `latest."privatenote"` |
| `B_OFFER_UU` | `varchar` |  | [ADEMPIERE.B_OFFER.B_OFFER_UU](../../../source/data-model/b/b_offer.md) | `latest."b_offer_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `B_OFFER_ID` | unique | primary-key | the source's primary key |
| `B_OFFER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `B_TOPIC_ID` | not_null | not-null | the source column is NOT NULL |
| `B_TOPIC_ID` | relationships → ADEMPIERE__B_TOPIC."B_TOPIC_ID" | foreign-key | foreign key BTOPIC_BOFFER |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_BOFFER |
| `AD_USER_ID` | relationships → ADEMPIERE__B_SELLER."AD_USER_ID" | foreign-key | foreign key BSELLER_BOFFER |
| `ISWILLINGTOCOMMIT` | not_null | not-null | the source column is NOT NULL |
| `B_SELLERFUNDS_ID` | not_null | not-null | the source column is NOT NULL |
| `B_SELLERFUNDS_ID` | relationships → ADEMPIERE__B_SELLERFUNDS."B_SELLERFUNDS_ID" | foreign-key | foreign key BSELLERFUNDS_BOFFER |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='B_OFFER') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'B_OFFER') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "B_OFFER_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "B_OFFER_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "B_TOPIC_ID",
    "AD_USER_ID",
    case "ISWILLINGTOCOMMIT" when 'Y' then true when 'N' then false end as "ISWILLINGTOCOMMIT",
    "B_SELLERFUNDS_ID",
    "TEXTMSG",
    "PRIVATENOTE",
    "B_OFFER_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
