---
title: "ADEMPIERE__C_DOCBASEGROUPLINE"
order: 619
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.91c1ab
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_DOCBASEGROUPLINE

The silver table `silver_ADEMPIERE.C_DOCBASEGROUPLINE` holds the source table `ADEMPIERE.C_DOCBASEGROUPLINE` cleaned and typed for use: 11 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_DOCBASEGROUPLINE](../../../source/data-model/c/c_docbasegroupline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_DOCBASEGROUPLINE` |
| Relation | `silver_ADEMPIERE.C_DOCBASEGROUPLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_DOCBASEGROUPLINE.sql` |
| Materialized | table |
| Key | C_DOCBASEGROUPLINE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_CLIENT_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | [ADEMPIERE.C_DOCBASEGROUPLINE.AD_CLIENT_ID](../../../source/data-model/c/c_docbasegroupline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_DOCBASEGROUPLINE.AD_ORG_ID](../../../source/data-model/c/c_docbasegroupline.md) | `latest."ad_org_id"` |
| `C_DOCBASEGROUPLINE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_DOCBASEGROUPLINE.C_DOCBASEGROUPLINE_ID](../../../source/data-model/c/c_docbasegroupline.md) | `latest."c_docbasegroupline_id"` |
| `C_DOCBASEGROUPLINE_UU` | `varchar` |  | [ADEMPIERE.C_DOCBASEGROUPLINE.C_DOCBASEGROUPLINE_UU](../../../source/data-model/c/c_docbasegroupline.md) | `latest."c_docbasegroupline_uu"` |
| `C_DOCBASEGROUP_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_DOCBASEGROUP."C_DOCBASEGROUP_ID" | [ADEMPIERE.C_DOCBASEGROUPLINE.C_DOCBASEGROUP_ID](../../../source/data-model/c/c_docbasegroupline.md) | `latest."c_docbasegroup_id"` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_DOCBASEGROUPLINE.CREATED](../../../source/data-model/c/c_docbasegroupline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_DOCBASEGROUPLINE.CREATEDBY](../../../source/data-model/c/c_docbasegroupline.md) | `latest."createdby"` |
| `DOCBASETYPE` | `varchar` | not_null, accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order | [ADEMPIERE.C_DOCBASEGROUPLINE.DOCBASETYPE](../../../source/data-model/c/c_docbasegroupline.md) | `latest."docbasetype"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_DOCBASEGROUPLINE.ISACTIVE](../../../source/data-model/c/c_docbasegroupline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_DOCBASEGROUPLINE.UPDATED](../../../source/data-model/c/c_docbasegroupline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_DOCBASEGROUPLINE.UPDATEDBY](../../../source/data-model/c/c_docbasegroupline.md) | `latest."updatedby"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | relationships → ADEMPIERE__AD_CLIENT."AD_CLIENT_ID" | foreign-key | foreign key ADCLIENT_CPERIODDOCGROUPLINE |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CPERIODDOCGROUPLINE |
| `C_DOCBASEGROUPLINE_ID` | unique | primary-key | the source's primary key |
| `C_DOCBASEGROUPLINE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCBASEGROUP_ID` | not_null | not-null | the source column is NOT NULL |
| `C_DOCBASEGROUP_ID` | relationships → ADEMPIERE__C_DOCBASEGROUP."C_DOCBASEGROUP_ID" | foreign-key | foreign key CPERIODDOCGROUP_CPERIODDOCGROU |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key CREATEDBY_CPERIODDOCGROUPLINE |
| `DOCBASETYPE` | not_null | not-null | the source column is NOT NULL |
| `DOCBASETYPE` | accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key UPDATEDBY_CPERIODDOCGROUPLINE |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_DOCBASEGROUPLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_DOCBASEGROUPLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_DOCBASEGROUPLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    "C_DOCBASEGROUPLINE_ID",
    "C_DOCBASEGROUPLINE_UU",
    "C_DOCBASEGROUP_ID",
    "CREATED",
    "CREATEDBY",
    "DOCBASETYPE",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "UPDATED",
    "UPDATEDBY",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
