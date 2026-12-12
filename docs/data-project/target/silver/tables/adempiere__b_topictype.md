---
title: "ADEMPIERE__B_TOPICTYPE"
order: 507
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.92ac0f
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__B_TOPICTYPE

The silver table `silver_ADEMPIERE.B_TOPICTYPE` holds the source table `ADEMPIERE.B_TOPICTYPE` cleaned and typed for use: 16 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.B_TOPICTYPE](../../../source/data-model/b/b_topictype.md) |
| Bronze | `bronze_idem_ADEMPIERE.B_TOPICTYPE` |
| Relation | `silver_ADEMPIERE.B_TOPICTYPE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__B_TOPICTYPE.sql` |
| Materialized | table |
| Key | B_TOPICTYPE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `B_TOPICTYPE_ID` | `bigint` | unique, not_null | [ADEMPIERE.B_TOPICTYPE.B_TOPICTYPE_ID](../../../source/data-model/b/b_topictype.md) | `latest."b_topictype_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.B_TOPICTYPE.AD_CLIENT_ID](../../../source/data-model/b/b_topictype.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.B_TOPICTYPE.AD_ORG_ID](../../../source/data-model/b/b_topictype.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.B_TOPICTYPE.ISACTIVE](../../../source/data-model/b/b_topictype.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.B_TOPICTYPE.CREATED](../../../source/data-model/b/b_topictype.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.B_TOPICTYPE.CREATEDBY](../../../source/data-model/b/b_topictype.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.B_TOPICTYPE.UPDATED](../../../source/data-model/b/b_topictype.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.B_TOPICTYPE.UPDATEDBY](../../../source/data-model/b/b_topictype.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.B_TOPICTYPE.NAME](../../../source/data-model/b/b_topictype.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.B_TOPICTYPE.DESCRIPTION](../../../source/data-model/b/b_topictype.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.B_TOPICTYPE.HELP](../../../source/data-model/b/b_topictype.md) | `latest."help"` |
| `M_PRICELIST_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.B_TOPICTYPE.M_PRICELIST_ID](../../../source/data-model/b/b_topictype.md) | `latest."m_pricelist_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.B_TOPICTYPE.M_PRODUCT_ID](../../../source/data-model/b/b_topictype.md) | `latest."m_product_id"` |
| `AUCTIONTYPE` | `varchar` | not_null | [ADEMPIERE.B_TOPICTYPE.AUCTIONTYPE](../../../source/data-model/b/b_topictype.md) | `latest."auctiontype"` |
| `M_PRODUCTMEMBER_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.B_TOPICTYPE.M_PRODUCTMEMBER_ID](../../../source/data-model/b/b_topictype.md) | `latest."m_productmember_id"` |
| `B_TOPICTYPE_UU` | `varchar` |  | [ADEMPIERE.B_TOPICTYPE.B_TOPICTYPE_UU](../../../source/data-model/b/b_topictype.md) | `latest."b_topictype_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `B_TOPICTYPE_ID` | unique | primary-key | the source's primary key |
| `B_TOPICTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPRICELIST_BTOPICTYPE |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_BTOPICTYPE |
| `AUCTIONTYPE` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCTMEMBER_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCTMEMBER_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_BTOPICTYPEMEMBER |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='B_TOPICTYPE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'B_TOPICTYPE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "B_TOPICTYPE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "B_TOPICTYPE_ID",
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
    "M_PRICELIST_ID",
    "M_PRODUCT_ID",
    "AUCTIONTYPE",
    "M_PRODUCTMEMBER_ID",
    "B_TOPICTYPE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
