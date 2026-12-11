---
title: "ADEMPIERE__A_ASSET_DELIVERY"
order: 462
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.6762ae
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__A_ASSET_DELIVERY

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_DELIVERY](../../../source/tables/adempiere.a_asset_delivery.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_DELIVERY` |
| Relation | `silver_ADEMPIERE.A_ASSET_DELIVERY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_DELIVERY.sql` |
| Materialized | table |
| Key | A_ASSET_DELIVERY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `A_ASSET_DELIVERY_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.A_ASSET_DELIVERY.A_ASSET_DELIVERY_ID](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."a_asset_delivery_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_DELIVERY.AD_CLIENT_ID](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_DELIVERY.AD_ORG_ID](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.A_ASSET_DELIVERY.ISACTIVE](../../../source/tables/adempiere.a_asset_delivery.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_DELIVERY.CREATED](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_DELIVERY.CREATEDBY](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_DELIVERY.UPDATED](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.A_ASSET_DELIVERY.UPDATEDBY](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."updatedby"` |
| `A_ASSET_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_DELIVERY.A_ASSET_ID](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."a_asset_id"` |
| `MOVEMENTDATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.A_ASSET_DELIVERY.MOVEMENTDATE](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."movementdate"` |
| `SERNO` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.SERNO](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."serno"` |
| `LOT` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.LOT](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."lot"` |
| `VERSIONNO` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.VERSIONNO](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."versionno"` |
| `M_INOUTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.A_ASSET_DELIVERY.M_INOUTLINE_ID](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."m_inoutline_id"` |
| `EMAIL` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.EMAIL](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."email"` |
| `MESSAGEID` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.MESSAGEID](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."messageid"` |
| `DELIVERYCONFIRMATION` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.DELIVERYCONFIRMATION](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."deliveryconfirmation"` |
| `URL` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.URL](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."url"` |
| `REMOTE_ADDR` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.REMOTE_ADDR](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."remote_addr"` |
| `REMOTE_HOST` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.REMOTE_HOST](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."remote_host"` |
| `REFERRER` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.REFERRER](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."referrer"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.A_ASSET_DELIVERY.AD_USER_ID](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."ad_user_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.DESCRIPTION](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."description"` |
| `M_PRODUCTDOWNLOAD_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCTDOWNLOAD."M_PRODUCTDOWNLOAD_ID" | [ADEMPIERE.A_ASSET_DELIVERY.M_PRODUCTDOWNLOAD_ID](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."m_productdownload_id"` |
| `A_ASSET_DELIVERY_UU` | `varchar` |  |  | [ADEMPIERE.A_ASSET_DELIVERY.A_ASSET_DELIVERY_UU](../../../source/tables/adempiere.a_asset_delivery.md) | `latest."a_asset_delivery_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `A_ASSET_DELIVERY_ID` | unique | primary-key | the source's primary key | — |
| `A_ASSET_DELIVERY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL | — |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_AASSETDELIVERY | — |
| `MOVEMENTDATE` | not_null | not-null | the source column is NOT NULL | — |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MOUTLINE_AASSETDELIVERY | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_AASSETDELIVERY | — |
| `M_PRODUCTDOWNLOAD_ID` | relationships → ADEMPIERE__M_PRODUCTDOWNLOAD."M_PRODUCTDOWNLOAD_ID" | foreign-key | foreign key MPRODUCTDL_AASSETDELIVERY | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_DELIVERY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_DELIVERY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_DELIVERY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_DELIVERY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "A_ASSET_ID",
    "MOVEMENTDATE",
    "SERNO",
    "LOT",
    "VERSIONNO",
    "M_INOUTLINE_ID",
    "EMAIL",
    "MESSAGEID",
    "DELIVERYCONFIRMATION",
    "URL",
    "REMOTE_ADDR",
    "REMOTE_HOST",
    "REFERRER",
    "AD_USER_ID",
    "DESCRIPTION",
    "M_PRODUCTDOWNLOAD_ID",
    "A_ASSET_DELIVERY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
