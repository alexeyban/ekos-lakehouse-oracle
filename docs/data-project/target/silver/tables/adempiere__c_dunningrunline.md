---
title: "ADEMPIERE__C_DUNNINGRUNLINE"
order: 628
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.2fb6f1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_DUNNINGRUNLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_DUNNINGRUNLINE](../../../source/tables/adempiere.c_dunningrunline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_DUNNINGRUNLINE` |
| Relation | `silver_ADEMPIERE.C_DUNNINGRUNLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_DUNNINGRUNLINE.sql` |
| Materialized | table |
| Key | C_DUNNINGRUNLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_DUNNINGRUNLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_DUNNINGRUNLINE.C_DUNNINGRUNLINE_ID](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."c_dunningrunline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.AD_CLIENT_ID](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.AD_ORG_ID](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.ISACTIVE](../../../source/tables/adempiere.c_dunningrunline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.CREATED](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.CREATEDBY](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.UPDATED](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.UPDATEDBY](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."updatedby"` |
| `C_DUNNINGRUNENTRY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DUNNINGRUNENTRY."C_DUNNINGRUNENTRY_ID" | [ADEMPIERE.C_DUNNINGRUNLINE.C_DUNNINGRUNENTRY_ID](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."c_dunningrunentry_id"` |
| `C_INVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_DUNNINGRUNLINE.C_INVOICE_ID](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."c_invoice_id"` |
| `C_PAYMENT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_DUNNINGRUNLINE.C_PAYMENT_ID](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."c_payment_id"` |
| `AMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.AMT](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."amt"` |
| `CONVERTEDAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.CONVERTEDAMT](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."convertedamt"` |
| `DAYSDUE` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.DAYSDUE](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."daysdue"` |
| `TIMESDUNNED` | `bigint` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.TIMESDUNNED](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."timesdunned"` |
| `INTERESTAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.INTERESTAMT](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."interestamt"` |
| `FEEAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.FEEAMT](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."feeamt"` |
| `TOTALAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.TOTALAMT](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."totalamt"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.PROCESSED](../../../source/tables/adempiere.c_dunningrunline.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINDISPUTE` | `boolean` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.ISINDISPUTE](../../../source/tables/adempiere.c_dunningrunline.md) | `CASE latest."isindispute" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `OPENAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_DUNNINGRUNLINE.OPENAMT](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."openamt"` |
| `C_INVOICEPAYSCHEDULE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICEPAYSCHEDULE."C_INVOICEPAYSCHEDULE_ID" | [ADEMPIERE.C_DUNNINGRUNLINE.C_INVOICEPAYSCHEDULE_ID](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."c_invoicepayschedule_id"` |
| `C_DUNNINGRUNLINE_UU` | `varchar` |  |  | [ADEMPIERE.C_DUNNINGRUNLINE.C_DUNNINGRUNLINE_UU](../../../source/tables/adempiere.c_dunningrunline.md) | `latest."c_dunningrunline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_DUNNINGRUNLINE_ID` | unique | primary-key | the source's primary key | — |
| `C_DUNNINGRUNLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_DUNNINGRUNENTRY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DUNNINGRUNENTRY_ID` | relationships → ADEMPIERE__C_DUNNINGRUNENTRY."C_DUNNINGRUNENTRY_ID" | foreign-key | foreign key CDUNNINGRUNENTRY_LINE | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CDUNNINGRUNLINE | — |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CDUNNINGRUNLINE | — |
| `AMT` | not_null | not-null | the source column is NOT NULL | — |
| `CONVERTEDAMT` | not_null | not-null | the source column is NOT NULL | — |
| `DAYSDUE` | not_null | not-null | the source column is NOT NULL | — |
| `TIMESDUNNED` | not_null | not-null | the source column is NOT NULL | — |
| `INTERESTAMT` | not_null | not-null | the source column is NOT NULL | — |
| `FEEAMT` | not_null | not-null | the source column is NOT NULL | — |
| `TOTALAMT` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `ISINDISPUTE` | not_null | not-null | the source column is NOT NULL | — |
| `OPENAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_INVOICEPAYSCHEDULE_ID` | relationships → ADEMPIERE__C_INVOICEPAYSCHEDULE."C_INVOICEPAYSCHEDULE_ID" | foreign-key | foreign key CINVOICEPAYSCHEDULE_CDUNNINGRU | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_DUNNINGRUNLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_DUNNINGRUNLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_DUNNINGRUNLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_DUNNINGRUNLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_DUNNINGRUNENTRY_ID",
    "C_INVOICE_ID",
    "C_PAYMENT_ID",
    "AMT",
    "CONVERTEDAMT",
    "DAYSDUE",
    "TIMESDUNNED",
    "INTERESTAMT",
    "FEEAMT",
    "TOTALAMT",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "ISINDISPUTE" when 'Y' then true when 'N' then false end as "ISINDISPUTE",
    "OPENAMT",
    "C_INVOICEPAYSCHEDULE_ID",
    "C_DUNNINGRUNLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
