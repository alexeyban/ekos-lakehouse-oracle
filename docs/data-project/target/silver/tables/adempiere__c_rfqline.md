---
title: "ADEMPIERE__C_RFQLINE"
order: 698
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.6b1fce
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_RFQLINE

The silver table `silver_ADEMPIERE.C_RFQLINE` holds the source table `ADEMPIERE.C_RFQLINE` cleaned and typed for use: 18 column(s) checked by 14 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_RFQLINE](../../../source/data-model/c/c_rfqline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_RFQLINE` |
| Relation | `silver_ADEMPIERE.C_RFQLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_RFQLINE.sql` |
| Materialized | table |
| Key | C_RFQLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_RFQLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_RFQLINE.C_RFQLINE_ID](../../../source/data-model/c/c_rfqline.md) | `latest."c_rfqline_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_RFQLINE.AD_CLIENT_ID](../../../source/data-model/c/c_rfqline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_RFQLINE.AD_ORG_ID](../../../source/data-model/c/c_rfqline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_RFQLINE.ISACTIVE](../../../source/data-model/c/c_rfqline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_RFQLINE.CREATED](../../../source/data-model/c/c_rfqline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_RFQLINE.CREATEDBY](../../../source/data-model/c/c_rfqline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_RFQLINE.UPDATED](../../../source/data-model/c/c_rfqline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_RFQLINE.UPDATEDBY](../../../source/data-model/c/c_rfqline.md) | `latest."updatedby"` |
| `C_RFQ_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_RFQ."C_RFQ_ID" | [ADEMPIERE.C_RFQLINE.C_RFQ_ID](../../../source/data-model/c/c_rfqline.md) | `latest."c_rfq_id"` |
| `LINE` | `bigint` | not_null | [ADEMPIERE.C_RFQLINE.LINE](../../../source/data-model/c/c_rfqline.md) | `latest."line"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_RFQLINE.M_PRODUCT_ID](../../../source/data-model/c/c_rfqline.md) | `latest."m_product_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.C_RFQLINE.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/c/c_rfqline.md) | `latest."m_attributesetinstance_id"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_RFQLINE.DESCRIPTION](../../../source/data-model/c/c_rfqline.md) | `latest."description"` |
| `HELP` | `varchar` |  | [ADEMPIERE.C_RFQLINE.HELP](../../../source/data-model/c/c_rfqline.md) | `latest."help"` |
| `DELIVERYDAYS` | `bigint` |  | [ADEMPIERE.C_RFQLINE.DELIVERYDAYS](../../../source/data-model/c/c_rfqline.md) | `latest."deliverydays"` |
| `DATEWORKCOMPLETE` | `timestamp(6)` |  | [ADEMPIERE.C_RFQLINE.DATEWORKCOMPLETE](../../../source/data-model/c/c_rfqline.md) | `latest."dateworkcomplete"` |
| `DATEWORKSTART` | `timestamp(6)` |  | [ADEMPIERE.C_RFQLINE.DATEWORKSTART](../../../source/data-model/c/c_rfqline.md) | `latest."dateworkstart"` |
| `C_RFQLINE_UU` | `varchar` |  | [ADEMPIERE.C_RFQLINE.C_RFQLINE_UU](../../../source/data-model/c/c_rfqline.md) | `latest."c_rfqline_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_RFQLINE_ID` | unique | primary-key | the source's primary key |
| `C_RFQLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_RFQ_ID` | not_null | not-null | the source column is NOT NULL |
| `C_RFQ_ID` | relationships → ADEMPIERE__C_RFQ."C_RFQ_ID" | foreign-key | foreign key CRFQ_CRFQLINE |
| `LINE` | not_null | not-null | the source column is NOT NULL |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CRFQLINE |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MASETINSTANCE_CRFQLINE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_RFQLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_RFQLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_RFQLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_RFQLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_RFQ_ID",
    "LINE",
    "M_PRODUCT_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "DESCRIPTION",
    "HELP",
    "DELIVERYDAYS",
    "DATEWORKCOMPLETE",
    "DATEWORKSTART",
    "C_RFQLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
