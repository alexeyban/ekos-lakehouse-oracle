---
title: "ADEMPIERE__C_INVOICEPAYSCHEDULE"
order: 639
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.71d907
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_INVOICEPAYSCHEDULE

The silver table `silver_ADEMPIERE.C_INVOICEPAYSCHEDULE` holds the source table `ADEMPIERE.C_INVOICEPAYSCHEDULE` cleaned and typed for use: 18 column(s) checked by 18 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_INVOICEPAYSCHEDULE](../../../source/data-model/c/c_invoicepayschedule.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_INVOICEPAYSCHEDULE` |
| Relation | `silver_ADEMPIERE.C_INVOICEPAYSCHEDULE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_INVOICEPAYSCHEDULE.sql` |
| Materialized | table |
| Key | C_INVOICEPAYSCHEDULE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_INVOICEPAYSCHEDULE_ID` | `bigint` | unique, not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.C_INVOICEPAYSCHEDULE_ID](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."c_invoicepayschedule_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.AD_CLIENT_ID](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.AD_ORG_ID](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.ISACTIVE](../../../source/data-model/c/c_invoicepayschedule.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.CREATED](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.CREATEDBY](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.UPDATED](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.UPDATEDBY](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."updatedby"` |
| `C_INVOICE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_INVOICEPAYSCHEDULE.C_INVOICE_ID](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."c_invoice_id"` |
| `C_PAYSCHEDULE_ID` | `bigint` | relationships → ADEMPIERE__C_PAYSCHEDULE."C_PAYSCHEDULE_ID" | [ADEMPIERE.C_INVOICEPAYSCHEDULE.C_PAYSCHEDULE_ID](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."c_payschedule_id"` |
| `DUEDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.DUEDATE](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."duedate"` |
| `DUEAMT` | `decimal(38,2)` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.DUEAMT](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."dueamt"` |
| `DISCOUNTDATE` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.DISCOUNTDATE](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."discountdate"` |
| `DISCOUNTAMT` | `decimal(38,0)` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.DISCOUNTAMT](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."discountamt"` |
| `ISVALID` | `boolean` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.ISVALID](../../../source/data-model/c/c_invoicepayschedule.md) | `CASE latest."isvalid" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.C_INVOICEPAYSCHEDULE.PROCESSING](../../../source/data-model/c/c_invoicepayschedule.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_INVOICEPAYSCHEDULE.PROCESSED](../../../source/data-model/c/c_invoicepayschedule.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_INVOICEPAYSCHEDULE_UU` | `varchar` |  | [ADEMPIERE.C_INVOICEPAYSCHEDULE.C_INVOICEPAYSCHEDULE_UU](../../../source/data-model/c/c_invoicepayschedule.md) | `latest."c_invoicepayschedule_uu"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `C_INVOICEPAYSCHEDULE_ID` | unique | primary-key | the source's primary key |
| `C_INVOICEPAYSCHEDULE_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CINVOICEPAYSCHED |
| `C_PAYSCHEDULE_ID` | relationships → ADEMPIERE__C_PAYSCHEDULE."C_PAYSCHEDULE_ID" | foreign-key | foreign key CPAYSCHEDULE_CINVOICEPAYSCHED |
| `DUEDATE` | not_null | not-null | the source column is NOT NULL |
| `DUEAMT` | not_null | not-null | the source column is NOT NULL |
| `DISCOUNTDATE` | not_null | not-null | the source column is NOT NULL |
| `DISCOUNTAMT` | not_null | not-null | the source column is NOT NULL |
| `ISVALID` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_INVOICEPAYSCHEDULE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_INVOICEPAYSCHEDULE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_INVOICEPAYSCHEDULE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_INVOICEPAYSCHEDULE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_INVOICE_ID",
    "C_PAYSCHEDULE_ID",
    "DUEDATE",
    "DUEAMT",
    "DISCOUNTDATE",
    "DISCOUNTAMT",
    case "ISVALID" when 'Y' then true when 'N' then false end as "ISVALID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_INVOICEPAYSCHEDULE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
