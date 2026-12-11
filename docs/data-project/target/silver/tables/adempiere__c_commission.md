---
title: "ADEMPIERE__C_COMMISSION"
order: 598
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.afbb06
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_COMMISSION

|  |  |
|---|---|
| Source | [ADEMPIERE.C_COMMISSION](../../../source/tables/adempiere.c_commission.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_COMMISSION` |
| Relation | `silver_ADEMPIERE.C_COMMISSION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_COMMISSION.sql` |
| Materialized | table |
| Key | C_COMMISSION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_COMMISSION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_COMMISSION.C_COMMISSION_ID](../../../source/tables/adempiere.c_commission.md) | `latest."c_commission_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_COMMISSION.AD_CLIENT_ID](../../../source/tables/adempiere.c_commission.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_COMMISSION.AD_ORG_ID](../../../source/tables/adempiere.c_commission.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_COMMISSION.ISACTIVE](../../../source/tables/adempiere.c_commission.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_COMMISSION.CREATED](../../../source/tables/adempiere.c_commission.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_COMMISSION.CREATEDBY](../../../source/tables/adempiere.c_commission.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_COMMISSION.UPDATED](../../../source/tables/adempiere.c_commission.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_COMMISSION.UPDATEDBY](../../../source/tables/adempiere.c_commission.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_COMMISSION.NAME](../../../source/tables/adempiere.c_commission.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_COMMISSION.DESCRIPTION](../../../source/tables/adempiere.c_commission.md) | `latest."description"` |
| `C_BPARTNER_ID` | `bigint` | SalesRep | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_COMMISSION.C_BPARTNER_ID](../../../source/tables/adempiere.c_commission.md) | `latest."c_bpartner_id"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_COMMISSION.C_CURRENCY_ID](../../../source/tables/adempiere.c_commission.md) | `latest."c_currency_id"` |
| `FREQUENCYTYPE` | `varchar` | AD_Reference_ID=225 - Weekly,Monthly,Quarterly | not_null, accepted_values ['M', 'Q', 'W', 'Y'] | [ADEMPIERE.C_COMMISSION.FREQUENCYTYPE](../../../source/tables/adempiere.c_commission.md) | `latest."frequencytype"` |
| `DOCBASISTYPE` | `varchar` | AD_Reference_ID=224 - Order, Invoice, Receipt | not_null, accepted_values ['I', 'O', 'R'] | [ADEMPIERE.C_COMMISSION.DOCBASISTYPE](../../../source/tables/adempiere.c_commission.md) | `latest."docbasistype"` |
| `LISTDETAILS` | `boolean` |  | not_null | [ADEMPIERE.C_COMMISSION.LISTDETAILS](../../../source/tables/adempiere.c_commission.md) | `CASE latest."listdetails" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATELASTRUN` | `timestamp(6)` |  |  | [ADEMPIERE.C_COMMISSION.DATELASTRUN](../../../source/tables/adempiere.c_commission.md) | `latest."datelastrun"` |
| `CREATEFROM` | `boolean` |  |  | [ADEMPIERE.C_COMMISSION.CREATEFROM](../../../source/tables/adempiere.c_commission.md) | `CASE latest."createfrom" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_COMMISSION.PROCESSING](../../../source/tables/adempiere.c_commission.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_COMMISSION.C_CHARGE_ID](../../../source/tables/adempiere.c_commission.md) | `latest."c_charge_id"` |
| `C_COMMISSION_UU` | `varchar` |  |  | [ADEMPIERE.C_COMMISSION.C_COMMISSION_UU](../../../source/tables/adempiere.c_commission.md) | `latest."c_commission_uu"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_COMMISSION.M_PRODUCT_ID](../../../source/tables/adempiere.c_commission.md) | `latest."m_product_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_COMMISSION_ID` | unique | primary-key | the source's primary key | — |
| `C_COMMISSION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CCOMMISSION | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CCOMMISSION | — |
| `FREQUENCYTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `FREQUENCYTYPE` | accepted_values ['M', 'Q', 'W', 'Y'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCBASISTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `DOCBASISTYPE` | accepted_values ['I', 'O', 'R'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `LISTDETAILS` | not_null | not-null | the source column is NOT NULL | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CCOMMISSION | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CCOMMISSION | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_COMMISSION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_COMMISSION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_COMMISSION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_COMMISSION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "C_BPARTNER_ID",
    "C_CURRENCY_ID",
    "FREQUENCYTYPE",
    "DOCBASISTYPE",
    case "LISTDETAILS" when 'Y' then true when 'N' then false end as "LISTDETAILS",
    "DATELASTRUN",
    case "CREATEFROM" when 'Y' then true when 'N' then false end as "CREATEFROM",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "C_CHARGE_ID",
    "C_COMMISSION_UU",
    "M_PRODUCT_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
