---
title: "ADEMPIERE__C_SUBSCRIPTION"
order: 713
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.697259
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_SUBSCRIPTION

The silver table `silver_ADEMPIERE.C_SUBSCRIPTION` holds the source table `ADEMPIERE.C_SUBSCRIPTION` cleaned and typed for use: 17 column(s) checked by 20 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_SUBSCRIPTION](../../../source/data-model/c/c_subscription.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_SUBSCRIPTION` |
| Relation | `silver_ADEMPIERE.C_SUBSCRIPTION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_SUBSCRIPTION.sql` |
| Materialized | table |
| Key | C_SUBSCRIPTION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_SUBSCRIPTION_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_SUBSCRIPTION.C_SUBSCRIPTION_ID](../../../source/data-model/c/c_subscription.md) | `latest."c_subscription_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_SUBSCRIPTION.AD_CLIENT_ID](../../../source/data-model/c/c_subscription.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_SUBSCRIPTION.AD_ORG_ID](../../../source/data-model/c/c_subscription.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_SUBSCRIPTION.ISACTIVE](../../../source/data-model/c/c_subscription.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_SUBSCRIPTION.CREATED](../../../source/data-model/c/c_subscription.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_SUBSCRIPTION.CREATEDBY](../../../source/data-model/c/c_subscription.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_SUBSCRIPTION.UPDATED](../../../source/data-model/c/c_subscription.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_SUBSCRIPTION.UPDATEDBY](../../../source/data-model/c/c_subscription.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_SUBSCRIPTION.NAME](../../../source/data-model/c/c_subscription.md) | `latest."name"` |
| `C_BPARTNER_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_SUBSCRIPTION.C_BPARTNER_ID](../../../source/data-model/c/c_subscription.md) | `latest."c_bpartner_id"` |
| `M_PRODUCT_ID` | `bigint` | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_SUBSCRIPTION.M_PRODUCT_ID](../../../source/data-model/c/c_subscription.md) | `latest."m_product_id"` |
| `C_SUBSCRIPTIONTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_SUBSCRIPTIONTYPE."C_SUBSCRIPTIONTYPE_ID" | [ADEMPIERE.C_SUBSCRIPTION.C_SUBSCRIPTIONTYPE_ID](../../../source/data-model/c/c_subscription.md) | `latest."c_subscriptiontype_id"` |
| `STARTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_SUBSCRIPTION.STARTDATE](../../../source/data-model/c/c_subscription.md) | `latest."startdate"` |
| `PAIDUNTILDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_SUBSCRIPTION.PAIDUNTILDATE](../../../source/data-model/c/c_subscription.md) | `latest."paiduntildate"` |
| `ISDUE` | `boolean` | not_null | [ADEMPIERE.C_SUBSCRIPTION.ISDUE](../../../source/data-model/c/c_subscription.md) | `CASE latest."isdue" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RENEWALDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_SUBSCRIPTION.RENEWALDATE](../../../source/data-model/c/c_subscription.md) | `latest."renewaldate"` |
| `C_SUBSCRIPTION_UU` | `varchar` |  | [ADEMPIERE.C_SUBSCRIPTION.C_SUBSCRIPTION_UU](../../../source/data-model/c/c_subscription.md) | `latest."c_subscription_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_SUBSCRIPTION_ID` | unique | primary-key | the source's primary key |
| `C_SUBSCRIPTION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CSUBSCRIPTION |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CSUBSCRIPTION |
| `C_SUBSCRIPTIONTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_SUBSCRIPTIONTYPE_ID` | relationships → ADEMPIERE__C_SUBSCRIPTIONTYPE."C_SUBSCRIPTIONTYPE_ID" | foreign-key | foreign key CSUBSCRTYPE_CSUBSCRIPTION |
| `STARTDATE` | not_null | not-null | the source column is NOT NULL |
| `PAIDUNTILDATE` | not_null | not-null | the source column is NOT NULL |
| `ISDUE` | not_null | not-null | the source column is NOT NULL |
| `RENEWALDATE` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_SUBSCRIPTION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_SUBSCRIPTION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_SUBSCRIPTION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_SUBSCRIPTION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "C_BPARTNER_ID",
    "M_PRODUCT_ID",
    "C_SUBSCRIPTIONTYPE_ID",
    "STARTDATE",
    "PAIDUNTILDATE",
    case "ISDUE" when 'Y' then true when 'N' then false end as "ISDUE",
    "RENEWALDATE",
    "C_SUBSCRIPTION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
