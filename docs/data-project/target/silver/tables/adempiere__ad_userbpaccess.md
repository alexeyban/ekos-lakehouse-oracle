---
title: "ADEMPIERE__AD_USERBPACCESS"
order: 396
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.b13319
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__AD_USERBPACCESS

The silver table `silver_ADEMPIERE.AD_USERBPACCESS` holds the source table `ADEMPIERE.AD_USERBPACCESS` cleaned and typed for use: 13 column(s) checked by 15 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.AD_USERBPACCESS](../../../source/data-model/ad/ad_userbpaccess.md) |
| Bronze | `bronze_idem_ADEMPIERE.AD_USERBPACCESS` |
| Relation | `silver_ADEMPIERE.AD_USERBPACCESS` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__AD_USERBPACCESS.sql` |
| Materialized | table |
| Key | AD_USERBPACCESS_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `AD_USERBPACCESS_ID` | `bigint` | unique, not_null | [ADEMPIERE.AD_USERBPACCESS.AD_USERBPACCESS_ID](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."ad_userbpaccess_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERBPACCESS.AD_CLIENT_ID](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.AD_USERBPACCESS.AD_ORG_ID](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.AD_USERBPACCESS.ISACTIVE](../../../source/data-model/ad/ad_userbpaccess.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERBPACCESS.CREATED](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERBPACCESS.CREATEDBY](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.AD_USERBPACCESS.UPDATED](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.AD_USERBPACCESS.UPDATEDBY](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."updatedby"` |
| `AD_USER_ID` | `bigint` | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.AD_USERBPACCESS.AD_USER_ID](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."ad_user_id"` |
| `BPACCESSTYPE` | `varchar` | not_null, accepted values `A` Assets, Download, `B` Business Documents, `R` Requests | [ADEMPIERE.AD_USERBPACCESS.BPACCESSTYPE](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."bpaccesstype"` |
| `R_REQUESTTYPE_ID` | `bigint` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | [ADEMPIERE.AD_USERBPACCESS.R_REQUESTTYPE_ID](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."r_requesttype_id"` |
| `DOCBASETYPE` | `varchar` | accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order | [ADEMPIERE.AD_USERBPACCESS.DOCBASETYPE](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."docbasetype"` |
| `AD_USERBPACCESS_UU` | `varchar` |  | [ADEMPIERE.AD_USERBPACCESS.AD_USERBPACCESS_UU](../../../source/data-model/ad/ad_userbpaccess.md) | `latest."ad_userbpaccess_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `AD_USERBPACCESS_ID` | unique | primary-key | the source's primary key |
| `AD_USERBPACCESS_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_ADUSERBPACCESS |
| `BPACCESSTYPE` | not_null | not-null | the source column is NOT NULL |
| `BPACCESSTYPE` | accepted values `A` Assets, Download, `B` Business Documents, `R` Requests | code-list | the application model's list (code-declared; the dictionary can add values) |
| `R_REQUESTTYPE_ID` | relationships → ADEMPIERE__R_REQUESTTYPE."R_REQUESTTYPE_ID" | foreign-key | foreign key RREQUESTTYPE_ADUSERBPACCESS |
| `DOCBASETYPE` | accepted values `APC` AP Credit Memo, `API` AP Invoice, `APP` AP Payment, `ARC` AR Credit Memo, `ARF` AR Pro Forma Invoice, `ARI` AR Invoice, `ARR` AR Receipt, `CMA` Payment Allocation, `CMB` Bank Statement, `CMC` Cash Journal, `DOO` Distribution Order, `FAA` Fixed Assets Addition, `FAD` Fixed Assets Disposal, `FDP` Fixed Assets Depreciation, `GLD` GL Document, `GLJ` GL Journal, `HRP` Payroll, `MCC` Manufacturing Cost Collector, `MMI` Material Physical Inventory, `MMM` Material Movement, `MMP` Material Production, `MMR` Material Receipt, `MMS` Material Delivery, `MOF` Maintenance Order, `MOP` Manufacturing Order, `MQO` Quality Order, `MXI` Match Invoice, `MXP` Match PO, `PJI` Project Issue, `POO` Purchase Order, `POR` Purchase Requisition, `SOO` Sales Order | code-list | the application model's list (code-declared; the dictionary can add values) |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='AD_USERBPACCESS') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'AD_USERBPACCESS') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "AD_USERBPACCESS_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "AD_USERBPACCESS_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "AD_USER_ID",
    "BPACCESSTYPE",
    "R_REQUESTTYPE_ID",
    "DOCBASETYPE",
    "AD_USERBPACCESS_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
