---
title: "ADEMPIERE__C_ALLOCATIONLINE"
order: 558
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.1c7785
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_ALLOCATIONLINE

The total of Amount+DiscountAmt+WriteOffAmt is the receivables/payables

|  |  |
|---|---|
| Source | [ADEMPIERE.C_ALLOCATIONLINE](../../../source/tables/adempiere.c_allocationline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_ALLOCATIONLINE` |
| Relation | `silver_ADEMPIERE.C_ALLOCATIONLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_ALLOCATIONLINE.sql` |
| Materialized | table |
| Key | C_ALLOCATIONLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_ALLOCATIONLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_ALLOCATIONLINE.C_ALLOCATIONLINE_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."c_allocationline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ALLOCATIONLINE.AD_CLIENT_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_ALLOCATIONLINE.AD_ORG_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_ALLOCATIONLINE.ISACTIVE](../../../source/tables/adempiere.c_allocationline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ALLOCATIONLINE.CREATED](../../../source/tables/adempiere.c_allocationline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ALLOCATIONLINE.CREATEDBY](../../../source/tables/adempiere.c_allocationline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_ALLOCATIONLINE.UPDATED](../../../source/tables/adempiere.c_allocationline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_ALLOCATIONLINE.UPDATEDBY](../../../source/tables/adempiere.c_allocationline.md) | `latest."updatedby"` |
| `ALLOCATIONNO` | `bigint` |  |  | [ADEMPIERE.C_ALLOCATIONLINE.ALLOCATIONNO](../../../source/tables/adempiere.c_allocationline.md) | `latest."allocationno"` |
| `DATETRX` | `timestamp(6)` |  |  | [ADEMPIERE.C_ALLOCATIONLINE.DATETRX](../../../source/tables/adempiere.c_allocationline.md) | `latest."datetrx"` |
| `ISMANUAL` | `boolean` | If not manual the open item balance of the business partner is updated |  | [ADEMPIERE.C_ALLOCATIONLINE.ISMANUAL](../../../source/tables/adempiere.c_allocationline.md) | `CASE latest."ismanual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_INVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_ALLOCATIONLINE.C_INVOICE_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."c_invoice_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_ALLOCATIONLINE.C_BPARTNER_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."c_bpartner_id"` |
| `C_ORDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | [ADEMPIERE.C_ALLOCATIONLINE.C_ORDER_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."c_order_id"` |
| `C_PAYMENT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | [ADEMPIERE.C_ALLOCATIONLINE.C_PAYMENT_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."c_payment_id"` |
| `C_CASHLINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID" | [ADEMPIERE.C_ALLOCATIONLINE.C_CASHLINE_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."c_cashline_id"` |
| `AMOUNT` | `decimal(38,2)` | PaymentAmount | not_null | [ADEMPIERE.C_ALLOCATIONLINE.AMOUNT](../../../source/tables/adempiere.c_allocationline.md) | `latest."amount"` |
| `DISCOUNTAMT` | `decimal(38,1)` |  | not_null | [ADEMPIERE.C_ALLOCATIONLINE.DISCOUNTAMT](../../../source/tables/adempiere.c_allocationline.md) | `latest."discountamt"` |
| `WRITEOFFAMT` | `decimal(38,1)` |  | not_null | [ADEMPIERE.C_ALLOCATIONLINE.WRITEOFFAMT](../../../source/tables/adempiere.c_allocationline.md) | `latest."writeoffamt"` |
| `OVERUNDERAMT` | `decimal(38,0)` |  |  | [ADEMPIERE.C_ALLOCATIONLINE.OVERUNDERAMT](../../../source/tables/adempiere.c_allocationline.md) | `latest."overunderamt"` |
| `C_ALLOCATIONHDR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID" | [ADEMPIERE.C_ALLOCATIONLINE.C_ALLOCATIONHDR_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."c_allocationhdr_id"` |
| `C_ALLOCATIONLINE_UU` | `varchar` |  |  | [ADEMPIERE.C_ALLOCATIONLINE.C_ALLOCATIONLINE_UU](../../../source/tables/adempiere.c_allocationline.md) | `latest."c_allocationline_uu"` |
| `C_CHARGE_ID` | `bigint` |  | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_ALLOCATIONLINE.C_CHARGE_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."c_charge_id"` |
| `C_BANKTRANSFER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BANKTRANSFER."C_BANKTRANSFER_ID" | [ADEMPIERE.C_ALLOCATIONLINE.C_BANKTRANSFER_ID](../../../source/tables/adempiere.c_allocationline.md) | `latest."c_banktransfer_id"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_ALLOCATIONLINE_ID` | unique | primary-key | the source's primary key | — |
| `C_ALLOCATIONLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CALLOCATIONLINE | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CALLOCATIONLINE | — |
| `C_ORDER_ID` | relationships → ADEMPIERE__C_ORDER."C_ORDER_ID" | foreign-key | foreign key CORDER_CALLOCATION | — |
| `C_PAYMENT_ID` | relationships → ADEMPIERE__C_PAYMENT."C_PAYMENT_ID" | foreign-key | foreign key CPAYMENT_CALLOCATIONLINE | — |
| `C_CASHLINE_ID` | relationships → ADEMPIERE__C_CASHLINE."C_CASHLINE_ID" | foreign-key | foreign key CCASHLINE_CALLOCATIONLINE | — |
| `AMOUNT` | not_null | not-null | the source column is NOT NULL | — |
| `DISCOUNTAMT` | not_null | not-null | the source column is NOT NULL | — |
| `WRITEOFFAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_ALLOCATIONHDR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_ALLOCATIONHDR_ID` | relationships → ADEMPIERE__C_ALLOCATIONHDR."C_ALLOCATIONHDR_ID" | foreign-key | foreign key CALLOCATION_CALLOCATIONLINE | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CALLOCATIONLINE | — |
| `C_BANKTRANSFER_ID` | relationships → ADEMPIERE__C_BANKTRANSFER."C_BANKTRANSFER_ID" | foreign-key | foreign key CBANKTRANSFER_CALLOCATIONLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_ALLOCATIONLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_ALLOCATIONLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_ALLOCATIONLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_ALLOCATIONLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "ALLOCATIONNO",
    "DATETRX",
    case "ISMANUAL" when 'Y' then true when 'N' then false end as "ISMANUAL",
    "C_INVOICE_ID",
    "C_BPARTNER_ID",
    "C_ORDER_ID",
    "C_PAYMENT_ID",
    "C_CASHLINE_ID",
    "AMOUNT",
    "DISCOUNTAMT",
    "WRITEOFFAMT",
    "OVERUNDERAMT",
    "C_ALLOCATIONHDR_ID",
    "C_ALLOCATIONLINE_UU",
    "C_CHARGE_ID",
    "C_BANKTRANSFER_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
