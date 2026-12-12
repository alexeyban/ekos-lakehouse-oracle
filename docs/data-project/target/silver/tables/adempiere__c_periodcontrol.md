---
title: "ADEMPIERE__C_PERIODCONTROL"
order: 672
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.3a9c84
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_PERIODCONTROL

The silver table `silver_ADEMPIERE.C_PERIODCONTROL` holds the source table `ADEMPIERE.C_PERIODCONTROL` cleaned and typed for use: 14 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PERIODCONTROL](../../../source/data-model/c/c_periodcontrol.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PERIODCONTROL` |
| Relation | `silver_ADEMPIERE.C_PERIODCONTROL` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PERIODCONTROL.sql` |
| Materialized | table |
| Key | C_PERIODCONTROL_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_PERIODCONTROL_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_PERIODCONTROL.C_PERIODCONTROL_ID](../../../source/data-model/c/c_periodcontrol.md) | `latest."c_periodcontrol_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_PERIODCONTROL.AD_CLIENT_ID](../../../source/data-model/c/c_periodcontrol.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_PERIODCONTROL.AD_ORG_ID](../../../source/data-model/c/c_periodcontrol.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_PERIODCONTROL.ISACTIVE](../../../source/data-model/c/c_periodcontrol.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PERIODCONTROL.CREATED](../../../source/data-model/c/c_periodcontrol.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PERIODCONTROL.CREATEDBY](../../../source/data-model/c/c_periodcontrol.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_PERIODCONTROL.UPDATED](../../../source/data-model/c/c_periodcontrol.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_PERIODCONTROL.UPDATEDBY](../../../source/data-model/c/c_periodcontrol.md) | `latest."updatedby"` |
| `C_PERIOD_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | [ADEMPIERE.C_PERIODCONTROL.C_PERIOD_ID](../../../source/data-model/c/c_periodcontrol.md) | `latest."c_period_id"` |
| `DOCBASETYPE` | `varchar` | not_null, accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order | [ADEMPIERE.C_PERIODCONTROL.DOCBASETYPE](../../../source/data-model/c/c_periodcontrol.md) | `latest."docbasetype"` |
| `PERIODSTATUS` | `varchar` | accepted values `C` Closed, `D` Document closed, `N` Never opened, `O` Open, `P` Permanently closed | [ADEMPIERE.C_PERIODCONTROL.PERIODSTATUS](../../../source/data-model/c/c_periodcontrol.md) | `latest."periodstatus"` |
| `PERIODACTION` | `varchar` | not_null, accepted values `C` Close Period, `D` Document Close Period, `N` &lt;No Action&gt;, `O` Open Period, `P` Permanently Close Period | [ADEMPIERE.C_PERIODCONTROL.PERIODACTION](../../../source/data-model/c/c_periodcontrol.md) | `latest."periodaction"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_PERIODCONTROL.PROCESSING](../../../source/data-model/c/c_periodcontrol.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_PERIODCONTROL_UU` | `varchar` |  | [ADEMPIERE.C_PERIODCONTROL.C_PERIODCONTROL_UU](../../../source/data-model/c/c_periodcontrol.md) | `latest."c_periodcontrol_uu"` |

Description is given for 1 of 14 rows only: `DOCBASETYPE` (C_Reference_ID=183).

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_PERIODCONTROL_ID` | unique | primary-key | the source's primary key |
| `C_PERIODCONTROL_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_PERIOD_ID` | not_null | not-null | the source column is NOT NULL |
| `C_PERIOD_ID` | relationships → ADEMPIERE__C_PERIOD."C_PERIOD_ID" | foreign-key | foreign key C_PERIOD_PERIODCONTROL |
| `DOCBASETYPE` | not_null | not-null | the source column is NOT NULL |
| `DOCBASETYPE` | accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PERIODSTATUS` | accepted values `C` Closed, `D` Document closed, `N` Never opened, `O` Open, `P` Permanently closed | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PERIODACTION` | not_null | not-null | the source column is NOT NULL |
| `PERIODACTION` | accepted values `C` Close Period, `D` Document Close Period, `N` &lt;No Action&gt;, `O` Open Period, `P` Permanently Close Period | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PERIODCONTROL') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PERIODCONTROL') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PERIODCONTROL_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PERIODCONTROL_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_PERIOD_ID",
    "DOCBASETYPE",
    "PERIODSTATUS",
    "PERIODACTION",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "C_PERIODCONTROL_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
