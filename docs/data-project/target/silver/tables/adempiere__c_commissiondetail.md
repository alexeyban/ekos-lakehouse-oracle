---
title: "ADEMPIERE__C_COMMISSIONDETAIL"
order: 600
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.900023
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_COMMISSIONDETAIL

The silver table `silver_ADEMPIERE.C_COMMISSIONDETAIL` holds the source table `ADEMPIERE.C_COMMISSIONDETAIL` cleaned and typed for use: 18 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_COMMISSIONDETAIL](../../../source/data-model/c/c_commissiondetail.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_COMMISSIONDETAIL` |
| Relation | `silver_ADEMPIERE.C_COMMISSIONDETAIL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_COMMISSIONDETAIL.sql` |
| Materialized | table |
| Key | C_COMMISSIONDETAIL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_COMMISSIONDETAIL_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_COMMISSIONDETAIL.C_COMMISSIONDETAIL_ID](../../../source/data-model/c/c_commissiondetail.md) | `latest."c_commissiondetail_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONDETAIL.AD_CLIENT_ID](../../../source/data-model/c/c_commissiondetail.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONDETAIL.AD_ORG_ID](../../../source/data-model/c/c_commissiondetail.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_COMMISSIONDETAIL.ISACTIVE](../../../source/data-model/c/c_commissiondetail.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_COMMISSIONDETAIL.CREATED](../../../source/data-model/c/c_commissiondetail.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONDETAIL.CREATEDBY](../../../source/data-model/c/c_commissiondetail.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_COMMISSIONDETAIL.UPDATED](../../../source/data-model/c/c_commissiondetail.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_COMMISSIONDETAIL.UPDATEDBY](../../../source/data-model/c/c_commissiondetail.md) | `latest."updatedby"` |
| `C_COMMISSIONAMT_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_COMMISSIONAMT."C_COMMISSIONAMT_ID" | [ADEMPIERE.C_COMMISSIONDETAIL.C_COMMISSIONAMT_ID](../../../source/data-model/c/c_commissiondetail.md) | `latest."c_commissionamt_id"` |
| `REFERENCE` | `varchar` |  | [ADEMPIERE.C_COMMISSIONDETAIL.REFERENCE](../../../source/data-model/c/c_commissiondetail.md) | `latest."reference"` |
| `C_ORDERLINE_ID` | `bigint` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | [ADEMPIERE.C_COMMISSIONDETAIL.C_ORDERLINE_ID](../../../source/data-model/c/c_commissiondetail.md) | `latest."c_orderline_id"` |
| `C_INVOICELINE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.C_COMMISSIONDETAIL.C_INVOICELINE_ID](../../../source/data-model/c/c_commissiondetail.md) | `latest."c_invoiceline_id"` |
| `INFO` | `varchar` |  | [ADEMPIERE.C_COMMISSIONDETAIL.INFO](../../../source/data-model/c/c_commissiondetail.md) | `latest."info"` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_COMMISSIONDETAIL.C_CURRENCY_ID](../../../source/data-model/c/c_commissiondetail.md) | `latest."c_currency_id"` |
| `ACTUALAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_COMMISSIONDETAIL.ACTUALAMT](../../../source/data-model/c/c_commissiondetail.md) | `latest."actualamt"` |
| `CONVERTEDAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.C_COMMISSIONDETAIL.CONVERTEDAMT](../../../source/data-model/c/c_commissiondetail.md) | `latest."convertedamt"` |
| `ACTUALQTY` | `decimal(38,10)` | not_null | [ADEMPIERE.C_COMMISSIONDETAIL.ACTUALQTY](../../../source/data-model/c/c_commissiondetail.md) | `latest."actualqty"` |
| `C_COMMISSIONDETAIL_UU` | `varchar` |  | [ADEMPIERE.C_COMMISSIONDETAIL.C_COMMISSIONDETAIL_UU](../../../source/data-model/c/c_commissiondetail.md) | `latest."c_commissiondetail_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_COMMISSIONDETAIL_ID` | unique | primary-key | the source's primary key |
| `C_COMMISSIONDETAIL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_COMMISSIONAMT_ID` | not_null | not-null | the source column is NOT NULL |
| `C_COMMISSIONAMT_ID` | relationships → ADEMPIERE__C_COMMISSIONAMT."C_COMMISSIONAMT_ID" | foreign-key | foreign key CCOMMISSIONAMT_CCOMDETAIL |
| `C_ORDERLINE_ID` | relationships → ADEMPIERE__C_ORDERLINE."C_ORDERLINE_ID" | foreign-key | foreign key CORDERLINE_CCOMMISSIONDETAIL |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_CCOMMISSIONDET |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CCOMMISSIONDETAIL |
| `ACTUALAMT` | not_null | not-null | the source column is NOT NULL |
| `CONVERTEDAMT` | not_null | not-null | the source column is NOT NULL |
| `ACTUALQTY` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_COMMISSIONDETAIL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_COMMISSIONDETAIL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_COMMISSIONDETAIL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_COMMISSIONDETAIL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_COMMISSIONAMT_ID",
    "REFERENCE",
    "C_ORDERLINE_ID",
    "C_INVOICELINE_ID",
    "INFO",
    "C_CURRENCY_ID",
    "ACTUALAMT",
    "CONVERTEDAMT",
    "ACTUALQTY",
    "C_COMMISSIONDETAIL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
