---
title: "ADEMPIERE__C_WITHHOLDING"
order: 737
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.5a7c98
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_WITHHOLDING

Withholding Certificate

|  |  |
|---|---|
| Source | [ADEMPIERE.C_WITHHOLDING](../../../source/tables/adempiere.c_withholding.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_WITHHOLDING` |
| Relation | `silver_ADEMPIERE.C_WITHHOLDING` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_WITHHOLDING.sql` |
| Materialized | table |
| Key | C_WITHHOLDING_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_WITHHOLDING_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_WITHHOLDING.C_WITHHOLDING_ID](../../../source/tables/adempiere.c_withholding.md) | `latest."c_withholding_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_WITHHOLDING.AD_CLIENT_ID](../../../source/tables/adempiere.c_withholding.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_WITHHOLDING.AD_ORG_ID](../../../source/tables/adempiere.c_withholding.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_WITHHOLDING.ISACTIVE](../../../source/tables/adempiere.c_withholding.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_WITHHOLDING.CREATED](../../../source/tables/adempiere.c_withholding.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_WITHHOLDING.CREATEDBY](../../../source/tables/adempiere.c_withholding.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_WITHHOLDING.UPDATED](../../../source/tables/adempiere.c_withholding.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_WITHHOLDING.UPDATEDBY](../../../source/tables/adempiere.c_withholding.md) | `latest."updatedby"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_WITHHOLDING.NAME](../../../source/tables/adempiere.c_withholding.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_WITHHOLDING.DESCRIPTION](../../../source/tables/adempiere.c_withholding.md) | `latest."description"` |
| `C_PAYMENTTERM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | [ADEMPIERE.C_WITHHOLDING.C_PAYMENTTERM_ID](../../../source/tables/adempiere.c_withholding.md) | `latest."c_paymentterm_id"` |
| `ISTAXWITHHOLDING` | `boolean` | Withhold tax amount only | not_null | [ADEMPIERE.C_WITHHOLDING.ISTAXWITHHOLDING](../../../source/tables/adempiere.c_withholding.md) | `CASE latest."istaxwithholding" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTAXPRORATED` | `boolean` | If no Tax Withholding, do I subtract part of the tax too | not_null | [ADEMPIERE.C_WITHHOLDING.ISTAXPRORATED](../../../source/tables/adempiere.c_withholding.md) | `CASE latest."istaxprorated" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISPAIDTO3PARTY` | `boolean` |  | not_null | [ADEMPIERE.C_WITHHOLDING.ISPAIDTO3PARTY](../../../source/tables/adempiere.c_withholding.md) | `CASE latest."ispaidto3party" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `BENEFICIARY` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_WITHHOLDING.BENEFICIARY](../../../source/tables/adempiere.c_withholding.md) | `latest."beneficiary"` |
| `ISPERCENTWITHHOLDING` | `boolean` |  | not_null | [ADEMPIERE.C_WITHHOLDING.ISPERCENTWITHHOLDING](../../../source/tables/adempiere.c_withholding.md) | `CASE latest."ispercentwithholding" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PERCENT` | `decimal(38,10)` |  |  | [ADEMPIERE.C_WITHHOLDING.PERCENT](../../../source/tables/adempiere.c_withholding.md) | `latest."percent"` |
| `FIXAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.C_WITHHOLDING.FIXAMT](../../../source/tables/adempiere.c_withholding.md) | `latest."fixamt"` |
| `THRESHOLDMIN` | `decimal(38,10)` |  |  | [ADEMPIERE.C_WITHHOLDING.THRESHOLDMIN](../../../source/tables/adempiere.c_withholding.md) | `latest."thresholdmin"` |
| `THRESHOLDMAX` | `decimal(38,10)` |  |  | [ADEMPIERE.C_WITHHOLDING.THRESHOLDMAX](../../../source/tables/adempiere.c_withholding.md) | `latest."thresholdmax"` |
| `MINAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.C_WITHHOLDING.MINAMT](../../../source/tables/adempiere.c_withholding.md) | `latest."minamt"` |
| `MAXAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.C_WITHHOLDING.MAXAMT](../../../source/tables/adempiere.c_withholding.md) | `latest."maxamt"` |
| `C_WITHHOLDING_UU` | `varchar` |  |  | [ADEMPIERE.C_WITHHOLDING.C_WITHHOLDING_UU](../../../source/tables/adempiere.c_withholding.md) | `latest."c_withholding_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_WITHHOLDING_ID` | unique | primary-key | the source's primary key | — |
| `C_WITHHOLDING_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_PAYMENTTERM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_PAYMENTTERM_ID` | relationships → ADEMPIERE__C_PAYMENTTERM."C_PAYMENTTERM_ID" | foreign-key | foreign key CPAYMENTTERM_CWITHHOLDING | — |
| `ISTAXWITHHOLDING` | not_null | not-null | the source column is NOT NULL | — |
| `ISTAXPRORATED` | not_null | not-null | the source column is NOT NULL | — |
| `ISPAIDTO3PARTY` | not_null | not-null | the source column is NOT NULL | — |
| `BENEFICIARY` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key BENEFICI_CWITHHOLDING | — |
| `ISPERCENTWITHHOLDING` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_WITHHOLDING') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_WITHHOLDING') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_WITHHOLDING_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_WITHHOLDING_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    "C_PAYMENTTERM_ID",
    case "ISTAXWITHHOLDING" when 'Y' then true when 'N' then false end as "ISTAXWITHHOLDING",
    case "ISTAXPRORATED" when 'Y' then true when 'N' then false end as "ISTAXPRORATED",
    case "ISPAIDTO3PARTY" when 'Y' then true when 'N' then false end as "ISPAIDTO3PARTY",
    "BENEFICIARY",
    case "ISPERCENTWITHHOLDING" when 'Y' then true when 'N' then false end as "ISPERCENTWITHHOLDING",
    "PERCENT",
    "FIXAMT",
    "THRESHOLDMIN",
    "THRESHOLDMAX",
    "MINAMT",
    "MAXAMT",
    "C_WITHHOLDING_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
