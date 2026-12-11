---
title: "ADEMPIERE__C_TAXDECLARATIONLINE"
order: 723
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.86f3f1
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_TAXDECLARATIONLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_TAXDECLARATIONLINE](../../../source/tables/adempiere.c_taxdeclarationline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_TAXDECLARATIONLINE` |
| Relation | `silver_ADEMPIERE.C_TAXDECLARATIONLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_TAXDECLARATIONLINE.sql` |
| Materialized | table |
| Key | C_TAXDECLARATIONLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_TAXDECLARATIONLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.C_TAXDECLARATIONLINE_ID](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."c_taxdeclarationline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.AD_CLIENT_ID](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.AD_ORG_ID](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.ISACTIVE](../../../source/tables/adempiere.c_taxdeclarationline.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.CREATED](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.CREATEDBY](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.UPDATED](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.UPDATEDBY](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."updatedby"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.LINE](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."line"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_TAXDECLARATIONLINE.DESCRIPTION](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."description"` |
| `ISMANUAL` | `boolean` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.ISMANUAL](../../../source/tables/adempiere.c_taxdeclarationline.md) | `CASE latest."ismanual" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_TAXDECLARATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_TAXDECLARATION."C_TAXDECLARATION_ID" | [ADEMPIERE.C_TAXDECLARATIONLINE.C_TAXDECLARATION_ID](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."c_taxdeclaration_id"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_TAXDECLARATIONLINE.C_BPARTNER_ID](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."c_bpartner_id"` |
| `C_TAX_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_TAX."C_TAX_ID" | [ADEMPIERE.C_TAXDECLARATIONLINE.C_TAX_ID](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."c_tax_id"` |
| `C_INVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_TAXDECLARATIONLINE.C_INVOICE_ID](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."c_invoice_id"` |
| `C_INVOICELINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.C_TAXDECLARATIONLINE.C_INVOICELINE_ID](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."c_invoiceline_id"` |
| `C_ALLOCATIONLINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_ALLOCATIONLINE."C_ALLOCATIONLINE_ID" | [ADEMPIERE.C_TAXDECLARATIONLINE.C_ALLOCATIONLINE_ID](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."c_allocationline_id"` |
| `C_CURRENCY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.C_TAXDECLARATIONLINE.C_CURRENCY_ID](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."c_currency_id"` |
| `TAXBASEAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.TAXBASEAMT](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."taxbaseamt"` |
| `TAXAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.TAXAMT](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."taxamt"` |
| `DATEACCT` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_TAXDECLARATIONLINE.DATEACCT](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."dateacct"` |
| `C_TAXDECLARATIONLINE_UU` | `varchar` |  |  | [ADEMPIERE.C_TAXDECLARATIONLINE.C_TAXDECLARATIONLINE_UU](../../../source/tables/adempiere.c_taxdeclarationline.md) | `latest."c_taxdeclarationline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_TAXDECLARATIONLINE_ID` | unique | primary-key | the source's primary key | — |
| `C_TAXDECLARATIONLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `ISMANUAL` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAXDECLARATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAXDECLARATION_ID` | relationships → ADEMPIERE__C_TAXDECLARATION."C_TAXDECLARATION_ID" | foreign-key | foreign key CTAXDECLARATION_CTAXDECLLINE | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CTAXDECLLINE | — |
| `C_TAX_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAX_ID` | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | foreign-key | foreign key CTAX_CTAXDECLLINE | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CTAXDECLLINE | — |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_CTAXDECLLINE | — |
| `C_ALLOCATIONLINE_ID` | relationships → ADEMPIERE__C_ALLOCATIONLINE."C_ALLOCATIONLINE_ID" | foreign-key | foreign key CALLOCATIONLINE_CTAXDECLLINE | — |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_CTAXDECLLINE | — |
| `TAXBASEAMT` | not_null | not-null | the source column is NOT NULL | — |
| `TAXAMT` | not_null | not-null | the source column is NOT NULL | — |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_TAXDECLARATIONLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_TAXDECLARATIONLINE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_TAXDECLARATIONLINE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_TAXDECLARATIONLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "LINE",
    "DESCRIPTION",
    case "ISMANUAL" when 'Y' then true when 'N' then false end as "ISMANUAL",
    "C_TAXDECLARATION_ID",
    "C_BPARTNER_ID",
    "C_TAX_ID",
    "C_INVOICE_ID",
    "C_INVOICELINE_ID",
    "C_ALLOCATIONLINE_ID",
    "C_CURRENCY_ID",
    "TAXBASEAMT",
    "TAXAMT",
    "DATEACCT",
    "C_TAXDECLARATIONLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
