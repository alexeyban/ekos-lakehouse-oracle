---
title: "ADEMPIERE__C_PAYMENTALLOCATE"
order: 661
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.4573ff
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_PAYMENTALLOCATE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PAYMENTALLOCATE](../../../source/tables/adempiere.c_paymentallocate.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PAYMENTALLOCATE` |
| Relation | `silver_ADEMPIERE.C_PAYMENTALLOCATE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PAYMENTALLOCATE.sql` |
| Materialized | table |
| Key | C_PAYMENTALLOCATE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_PAYMENTALLOCATE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_PAYMENTALLOCATE.C_PAYMENTALLOCATE_ID](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."c_paymentallocate_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.AD_CLIENT_ID](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.AD_ORG_ID](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.ISACTIVE](../../../source/tables/adempiere.c_paymentallocate.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.CREATED](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.CREATEDBY](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.UPDATED](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.UPDATEDBY](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."updatedby"` |
| `C_PAYMENT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_PAYMENTALLOCATE.C_PAYMENT_ID](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."c_payment_id"` |
| `C_INVOICE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_PAYMENTALLOCATE.C_INVOICE_ID](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."c_invoice_id"` |
| `AMOUNT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.AMOUNT](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."amount"` |
| `DISCOUNTAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.DISCOUNTAMT](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."discountamt"` |
| `WRITEOFFAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.WRITEOFFAMT](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."writeoffamt"` |
| `OVERUNDERAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_PAYMENTALLOCATE.OVERUNDERAMT](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."overunderamt"` |
| `INVOICEAMT` | `decimal(38,10)` |  |  | [ADEMPIERE.C_PAYMENTALLOCATE.INVOICEAMT](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."invoiceamt"` |
| `C_ALLOCATIONLINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_ALLOCATIONLINE."C_ALLOCATIONLINE_ID" | [ADEMPIERE.C_PAYMENTALLOCATE.C_ALLOCATIONLINE_ID](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."c_allocationline_id"` |
| `C_PAYMENTALLOCATE_UU` | `varchar` |  |  | [ADEMPIERE.C_PAYMENTALLOCATE.C_PAYMENTALLOCATE_UU](../../../source/tables/adempiere.c_paymentallocate.md) | `latest."c_paymentallocate_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_PAYMENTALLOCATE_ID` | unique | primary-key | the source's primary key | — |
| `C_PAYMENTALLOCATE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_PAYMENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CPAYMENTALLOCATE | — |
| `C_INVOICE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CPAYMENTALLOCATE | — |
| `AMOUNT` | not_null | not-null | the source column is NOT NULL | — |
| `DISCOUNTAMT` | not_null | not-null | the source column is NOT NULL | — |
| `WRITEOFFAMT` | not_null | not-null | the source column is NOT NULL | — |
| `OVERUNDERAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_ALLOCATIONLINE_ID` | relationships → ADEMPIERE__C_ALLOCATIONLINE."C_ALLOCATIONLINE_ID" | foreign-key | foreign key CPAYMTALLOCATE_CALLOCATIONLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PAYMENTALLOCATE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PAYMENTALLOCATE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PAYMENTALLOCATE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PAYMENTALLOCATE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_PAYMENT_ID",
    "C_INVOICE_ID",
    "AMOUNT",
    "DISCOUNTAMT",
    "WRITEOFFAMT",
    "OVERUNDERAMT",
    "INVOICEAMT",
    "C_ALLOCATIONLINE_ID",
    "C_PAYMENTALLOCATE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
