---
title: "ADEMPIERE__C_RFQRESPONSE"
order: 700
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.e0a95a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_RFQRESPONSE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_RFQRESPONSE](../../../source/tables/adempiere.c_rfqresponse.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_RFQRESPONSE` |
| Relation | `silver_ADEMPIERE.C_RFQRESPONSE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_RFQRESPONSE.sql` |
| Materialized | table |
| Key | C_RFQRESPONSE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_RFQRESPONSE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_RFQRESPONSE.C_RFQRESPONSE_ID](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."c_rfqresponse_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.AD_CLIENT_ID](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.AD_ORG_ID](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.ISACTIVE](../../../source/tables/adempiere.c_rfqresponse.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.CREATED](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.CREATEDBY](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.UPDATED](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.UPDATEDBY](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."updatedby"` |
| `C_RFQ_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_RFQ."C_RFQ_ID" | [ADEMPIERE.C_RFQRESPONSE.C_RFQ_ID](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."c_rfq_id"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.NAME](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_RFQRESPONSE.DESCRIPTION](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.C_RFQRESPONSE.HELP](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."help"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_RFQRESPONSE.C_BPARTNER_ID](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_RFQRESPONSE.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."c_bpartner_location_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_RFQRESPONSE.AD_USER_ID](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."ad_user_id"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_RFQRESPONSE.C_CURRENCY_ID](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."c_currency_id"` |
| `DATEINVITED` | `timestamp(6)` |  |  | [ADEMPIERE.C_RFQRESPONSE.DATEINVITED](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."dateinvited"` |
| `DATERESPONSE` | `timestamp(6)` |  |  | [ADEMPIERE.C_RFQRESPONSE.DATERESPONSE](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."dateresponse"` |
| `DATEWORKSTART` | `timestamp(6)` |  |  | [ADEMPIERE.C_RFQRESPONSE.DATEWORKSTART](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."dateworkstart"` |
| `DELIVERYDAYS` | `bigint` |  |  | [ADEMPIERE.C_RFQRESPONSE.DELIVERYDAYS](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."deliverydays"` |
| `DATEWORKCOMPLETE` | `timestamp(6)` |  |  | [ADEMPIERE.C_RFQRESPONSE.DATEWORKCOMPLETE](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."dateworkcomplete"` |
| `PRICE` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.PRICE](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."price"` |
| `ISSELFSERVICE` | `boolean` | Was entered and/or can be edited by user via Self Service | not_null | [ADEMPIERE.C_RFQRESPONSE.ISSELFSERVICE](../../../source/tables/adempiere.c_rfqresponse.md) | `CASE latest."isselfservice" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISCOMPLETE` | `boolean` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.ISCOMPLETE](../../../source/tables/adempiere.c_rfqresponse.md) | `CASE latest."iscomplete" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISSELECTEDWINNER` | `boolean` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.ISSELECTEDWINNER](../../../source/tables/adempiere.c_rfqresponse.md) | `CASE latest."isselectedwinner" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RANKING` | `bigint` |  |  | [ADEMPIERE.C_RFQRESPONSE.RANKING](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."ranking"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_RFQRESPONSE.PROCESSING](../../../source/tables/adempiere.c_rfqresponse.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_ORDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_RFQRESPONSE.C_ORDER_ID](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."c_order_id"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_RFQRESPONSE.PROCESSED](../../../source/tables/adempiere.c_rfqresponse.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CHECKCOMPLETE` | `varchar` |  |  | [ADEMPIERE.C_RFQRESPONSE.CHECKCOMPLETE](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."checkcomplete"` |
| `C_RFQRESPONSE_UU` | `varchar` |  |  | [ADEMPIERE.C_RFQRESPONSE.C_RFQRESPONSE_UU](../../../source/tables/adempiere.c_rfqresponse.md) | `latest."c_rfqresponse_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_RFQRESPONSE_ID` | unique | primary-key | the source's primary key | — |
| `C_RFQRESPONSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_RFQ_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_RFQ_ID` | relationships → ADEMPIERE__C_RFQ."C_RFQ_ID" | foreign-key | foreign key CRFQ_CRFQRESPONSE | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CRFQRESPONSE | — |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPLOCATION_CRFQRESPONSE | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CRFQRESPONSE | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CRFQRESPONSE | — |
| `PRICE` | not_null | not-null | the source column is NOT NULL | — |
| `ISSELFSERVICE` | not_null | not-null | the source column is NOT NULL | — |
| `ISCOMPLETE` | not_null | not-null | the source column is NOT NULL | — |
| `ISSELECTEDWINNER` | not_null | not-null | the source column is NOT NULL | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CRFQRESPONSE | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_RFQRESPONSE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_RFQRESPONSE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_RFQRESPONSE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_RFQRESPONSE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_RFQ_ID",
    "NAME",
    "DESCRIPTION",
    "HELP",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "AD_USER_ID",
    "C_CURRENCY_ID",
    "DATEINVITED",
    "DATERESPONSE",
    "DATEWORKSTART",
    "DELIVERYDAYS",
    "DATEWORKCOMPLETE",
    "PRICE",
    case "ISSELFSERVICE" when 'Y' then true when 'N' then false end as "ISSELFSERVICE",
    case "ISCOMPLETE" when 'Y' then true when 'N' then false end as "ISCOMPLETE",
    case "ISSELECTEDWINNER" when 'Y' then true when 'N' then false end as "ISSELECTEDWINNER",
    "RANKING",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "C_ORDER_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "CHECKCOMPLETE",
    "C_RFQRESPONSE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
