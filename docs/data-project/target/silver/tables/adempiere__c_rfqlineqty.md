---
title: "ADEMPIERE__C_RFQLINEQTY"
order: 699
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.b0d1fe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_RFQLINEQTY

|  |  |
|---|---|
| Source | [ADEMPIERE.C_RFQLINEQTY](../../../source/tables/adempiere.c_rfqlineqty.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_RFQLINEQTY` |
| Relation | `silver_ADEMPIERE.C_RFQLINEQTY` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_RFQLINEQTY.sql` |
| Materialized | table |
| Key | C_RFQLINEQTY_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_RFQLINEQTY_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_RFQLINEQTY.C_RFQLINEQTY_ID](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."c_rfqlineqty_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.AD_CLIENT_ID](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.AD_ORG_ID](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.ISACTIVE](../../../source/tables/adempiere.c_rfqlineqty.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.CREATED](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.CREATEDBY](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.UPDATED](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.UPDATEDBY](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."updatedby"` |
| `C_RFQLINE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_RFQLINE."C_RFQLINE_ID" | [ADEMPIERE.C_RFQLINEQTY.C_RFQLINE_ID](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."c_rfqline_id"` |
| `C_UOM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.C_RFQLINEQTY.C_UOM_ID](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."c_uom_id"` |
| `QTY` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.QTY](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."qty"` |
| `MARGIN` | `decimal(38,0)` |  |  | [ADEMPIERE.C_RFQLINEQTY.MARGIN](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."margin"` |
| `ISPURCHASEQTY` | `boolean` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.ISPURCHASEQTY](../../../source/tables/adempiere.c_rfqlineqty.md) | `CASE latest."ispurchaseqty" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `BESTRESPONSEAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_RFQLINEQTY.BESTRESPONSEAMT](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."bestresponseamt"` |
| `ISOFFERQTY` | `boolean` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.ISOFFERQTY](../../../source/tables/adempiere.c_rfqlineqty.md) | `CASE latest."isofferqty" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `OFFERAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_RFQLINEQTY.OFFERAMT](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."offeramt"` |
| `BENCHMARKPRICE` | `decimal(38,0)` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.BENCHMARKPRICE](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."benchmarkprice"` |
| `ISRFQQTY` | `boolean` |  | not_null | [ADEMPIERE.C_RFQLINEQTY.ISRFQQTY](../../../source/tables/adempiere.c_rfqlineqty.md) | `CASE latest."isrfqqty" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_RFQLINEQTY_UU` | `varchar` |  |  | [ADEMPIERE.C_RFQLINEQTY.C_RFQLINEQTY_UU](../../../source/tables/adempiere.c_rfqlineqty.md) | `latest."c_rfqlineqty_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_RFQLINEQTY_ID` | unique | primary-key | the source's primary key | — |
| `C_RFQLINEQTY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_RFQLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_RFQLINE_ID` | relationships → ADEMPIERE__C_RFQLINE."C_RFQLINE_ID" | foreign-key | foreign key CRFQLINE_CRFQLINEQTY | — |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_CRFQLINEQTY | — |
| `QTY` | not_null | not-null | the source column is NOT NULL | — |
| `ISPURCHASEQTY` | not_null | not-null | the source column is NOT NULL | — |
| `ISOFFERQTY` | not_null | not-null | the source column is NOT NULL | — |
| `BENCHMARKPRICE` | not_null | not-null | the source column is NOT NULL | — |
| `ISRFQQTY` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_RFQLINEQTY') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_RFQLINEQTY') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_RFQLINEQTY_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_RFQLINEQTY_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_RFQLINE_ID",
    "C_UOM_ID",
    "QTY",
    "MARGIN",
    case "ISPURCHASEQTY" when 'Y' then true when 'N' then false end as "ISPURCHASEQTY",
    "BESTRESPONSEAMT",
    case "ISOFFERQTY" when 'Y' then true when 'N' then false end as "ISOFFERQTY",
    "OFFERAMT",
    "BENCHMARKPRICE",
    case "ISRFQQTY" when 'Y' then true when 'N' then false end as "ISRFQQTY",
    "C_RFQLINEQTY_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
