---
title: "ADEMPIERE__C_INVOICETAX"
order: 641
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.552ebe
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__C_INVOICETAX

The silver table `silver_ADEMPIERE.C_INVOICETAX` holds the source table `ADEMPIERE.C_INVOICETAX` cleaned and typed for use: 15 column(s) checked by 17 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.C_INVOICETAX](../../../source/data-model/c/c_invoicetax.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_INVOICETAX` |
| Relation | `silver_ADEMPIERE.C_INVOICETAX` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_INVOICETAX.sql` |
| Materialized | table |
| Key | C_TAX_ID, C_INVOICE_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `C_TAX_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_TAX."C_TAX_ID" | [ADEMPIERE.C_INVOICETAX.C_TAX_ID](../../../source/data-model/c/c_invoicetax.md) | `bronze."c_tax_id"` |
| `C_INVOICE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_INVOICETAX.C_INVOICE_ID](../../../source/data-model/c/c_invoicetax.md) | `bronze."c_invoice_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.C_INVOICETAX.AD_CLIENT_ID](../../../source/data-model/c/c_invoicetax.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.C_INVOICETAX.AD_ORG_ID](../../../source/data-model/c/c_invoicetax.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.C_INVOICETAX.ISACTIVE](../../../source/data-model/c/c_invoicetax.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICETAX.CREATED](../../../source/data-model/c/c_invoicetax.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INVOICETAX.CREATEDBY](../../../source/data-model/c/c_invoicetax.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.C_INVOICETAX.UPDATED](../../../source/data-model/c/c_invoicetax.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.C_INVOICETAX.UPDATEDBY](../../../source/data-model/c/c_invoicetax.md) | `bronze."updatedby"` |
| `TAXBASEAMT` | `decimal(38,1)` | not_null | [ADEMPIERE.C_INVOICETAX.TAXBASEAMT](../../../source/data-model/c/c_invoicetax.md) | `bronze."taxbaseamt"` |
| `TAXAMT` | `decimal(38,2)` | not_null | [ADEMPIERE.C_INVOICETAX.TAXAMT](../../../source/data-model/c/c_invoicetax.md) | `bronze."taxamt"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.C_INVOICETAX.PROCESSED](../../../source/data-model/c/c_invoicetax.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTAXINCLUDED` | `boolean` | not_null | [ADEMPIERE.C_INVOICETAX.ISTAXINCLUDED](../../../source/data-model/c/c_invoicetax.md) | `CASE bronze."istaxincluded" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_INVOICETAX_UU` | `varchar` |  | [ADEMPIERE.C_INVOICETAX.C_INVOICETAX_UU](../../../source/data-model/c/c_invoicetax.md) | `bronze."c_invoicetax_uu"` |
| `C_TAXPROVIDER_ID` | `bigint` | relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID" | [ADEMPIERE.C_INVOICETAX.C_TAXPROVIDER_ID](../../../source/data-model/c/c_invoicetax.md) | `bronze."c_taxprovider_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| _model_ | unique combination (C_TAX_ID, C_INVOICE_ID) | primary-key | the source's primary key |
| `C_TAX_ID` | not_null | not-null | the source column is NOT NULL |
| `C_TAX_ID` | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | foreign-key | foreign key CTAX_CINVOICETAX |
| `C_INVOICE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CINVOICETAX |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `TAXBASEAMT` | not_null | not-null | the source column is NOT NULL |
| `TAXAMT` | not_null | not-null | the source column is NOT NULL |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `ISTAXINCLUDED` | not_null | not-null | the source column is NOT NULL |
| `C_TAXPROVIDER_ID` | relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID" | foreign-key | foreign key CTAXPROVIDER_CINVOICETAX |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_INVOICETAX') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_INVOICETAX') }}
)

select
    "C_TAX_ID",
    "C_INVOICE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "TAXBASEAMT",
    "TAXAMT",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "ISTAXINCLUDED" when 'Y' then true when 'N' then false end as "ISTAXINCLUDED",
    "C_INVOICETAX_UU",
    "C_TAXPROVIDER_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
