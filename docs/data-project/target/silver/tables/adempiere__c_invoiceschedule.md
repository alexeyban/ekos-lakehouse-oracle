---
title: "ADEMPIERE__C_INVOICESCHEDULE"
order: 640
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.ae6c08
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_INVOICESCHEDULE

The silver table `silver_ADEMPIERE.C_INVOICESCHEDULE` holds the source table `ADEMPIERE.C_INVOICESCHEDULE` cleaned and typed for use: 20 column(s) checked by 16 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_INVOICESCHEDULE](../../../source/data-model/c/c_invoiceschedule.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_INVOICESCHEDULE` |
| Relation | `silver_ADEMPIERE.C_INVOICESCHEDULE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_INVOICESCHEDULE.sql` |
| Materialized | table |
| Key | C_INVOICESCHEDULE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_INVOICESCHEDULE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_INVOICESCHEDULE.C_INVOICESCHEDULE_ID](../../../source/data-model/c/c_invoiceschedule.md) | `latest."c_invoiceschedule_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_INVOICESCHEDULE.AD_CLIENT_ID](../../../source/data-model/c/c_invoiceschedule.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_INVOICESCHEDULE.AD_ORG_ID](../../../source/data-model/c/c_invoiceschedule.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_INVOICESCHEDULE.ISACTIVE](../../../source/data-model/c/c_invoiceschedule.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICESCHEDULE.CREATED](../../../source/data-model/c/c_invoiceschedule.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INVOICESCHEDULE.CREATEDBY](../../../source/data-model/c/c_invoiceschedule.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICESCHEDULE.UPDATED](../../../source/data-model/c/c_invoiceschedule.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INVOICESCHEDULE.UPDATEDBY](../../../source/data-model/c/c_invoiceschedule.md) | `latest."updatedby"` |
| `NAME` | `varchar` | not_null | [ADEMPIERE.C_INVOICESCHEDULE.NAME](../../../source/data-model/c/c_invoiceschedule.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.C_INVOICESCHEDULE.DESCRIPTION](../../../source/data-model/c/c_invoiceschedule.md) | `latest."description"` |
| `ISAMOUNT` | `boolean` | not_null | [ADEMPIERE.C_INVOICESCHEDULE.ISAMOUNT](../../../source/data-model/c/c_invoiceschedule.md) | `CASE latest."isamount" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AMT` | `decimal(38,0)` |  | [ADEMPIERE.C_INVOICESCHEDULE.AMT](../../../source/data-model/c/c_invoiceschedule.md) | `latest."amt"` |
| `INVOICEFREQUENCY` | `varchar` | not_null, accepted values `D` Daily, `M` Monthly, `T` Twice Monthly, `W` Weekly | [ADEMPIERE.C_INVOICESCHEDULE.INVOICEFREQUENCY](../../../source/data-model/c/c_invoiceschedule.md) | `latest."invoicefrequency"` |
| `INVOICEWEEKDAY` | `varchar` | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday | [ADEMPIERE.C_INVOICESCHEDULE.INVOICEWEEKDAY](../../../source/data-model/c/c_invoiceschedule.md) | `latest."invoiceweekday"` |
| `INVOICEWEEKDAYCUTOFF` | `varchar` | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday | [ADEMPIERE.C_INVOICESCHEDULE.INVOICEWEEKDAYCUTOFF](../../../source/data-model/c/c_invoiceschedule.md) | `latest."invoiceweekdaycutoff"` |
| `EVENINVOICEWEEK` | `boolean` |  | [ADEMPIERE.C_INVOICESCHEDULE.EVENINVOICEWEEK](../../../source/data-model/c/c_invoiceschedule.md) | `CASE latest."eveninvoiceweek" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `INVOICEDAY` | `bigint` |  | [ADEMPIERE.C_INVOICESCHEDULE.INVOICEDAY](../../../source/data-model/c/c_invoiceschedule.md) | `latest."invoiceday"` |
| `INVOICEDAYCUTOFF` | `bigint` |  | [ADEMPIERE.C_INVOICESCHEDULE.INVOICEDAYCUTOFF](../../../source/data-model/c/c_invoiceschedule.md) | `latest."invoicedaycutoff"` |
| `ISDEFAULT` | `boolean` | not_null | [ADEMPIERE.C_INVOICESCHEDULE.ISDEFAULT](../../../source/data-model/c/c_invoiceschedule.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_INVOICESCHEDULE_UU` | `varchar` |  | [ADEMPIERE.C_INVOICESCHEDULE.C_INVOICESCHEDULE_UU](../../../source/data-model/c/c_invoiceschedule.md) | `latest."c_invoiceschedule_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_INVOICESCHEDULE_ID` | unique | primary-key | the source's primary key |
| `C_INVOICESCHEDULE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `NAME` | not_null | not-null | the source column is NOT NULL |
| `ISAMOUNT` | not_null | not-null | the source column is NOT NULL |
| `INVOICEFREQUENCY` | not_null | not-null | the source column is NOT NULL |
| `INVOICEFREQUENCY` | accepted values `D` Daily, `M` Monthly, `T` Twice Monthly, `W` Weekly | code-list | the application model's list (code-declared; the dictionary can add values) |
| `INVOICEWEEKDAY` | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday | code-list | the application model's list (code-declared; the dictionary can add values) |
| `INVOICEWEEKDAYCUTOFF` | accepted values `1` Monday, `2` Tuesday, `3` Wednesday, `4` Thursday, `5` Friday, `6` Saturday, `7` Sunday | code-list | the application model's list (code-declared; the dictionary can add values) |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_INVOICESCHEDULE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_INVOICESCHEDULE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_INVOICESCHEDULE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_INVOICESCHEDULE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "NAME",
    "DESCRIPTION",
    case "ISAMOUNT" when 'Y' then true when 'N' then false end as "ISAMOUNT",
    "AMT",
    "INVOICEFREQUENCY",
    "INVOICEWEEKDAY",
    "INVOICEWEEKDAYCUTOFF",
    case "EVENINVOICEWEEK" when 'Y' then true when 'N' then false end as "EVENINVOICEWEEK",
    "INVOICEDAY",
    "INVOICEDAYCUTOFF",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    "C_INVOICESCHEDULE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
