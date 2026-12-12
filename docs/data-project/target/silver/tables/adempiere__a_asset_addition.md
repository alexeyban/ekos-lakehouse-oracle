---
title: "ADEMPIERE__A_ASSET_ADDITION"
order: 458
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 2.7ad8be
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@2
---

# ADEMPIERE__A_ASSET_ADDITION

The silver table `silver_ADEMPIERE.A_ASSET_ADDITION` holds the source table `ADEMPIERE.A_ASSET_ADDITION` cleaned and typed for use: 52 column(s) checked by 49 test(s). Below: where each column comes from, how it is checked and the SQL that builds it.

|  |  |
|---|---|
| Source | [ADEMPIERE.A_ASSET_ADDITION](../../../source/data-model/a/a_asset_addition.md) |
| Bronze | `bronze_idem_ADEMPIERE.A_ASSET_ADDITION` |
| Relation | `silver_ADEMPIERE.A_ASSET_ADDITION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__A_ASSET_ADDITION.sql` |
| Materialized | table |
| Key | A_ASSET_ADDITION_ID |

## Columns

| Column | Type | Tests | From source | Transform |
|---|---|---|---|---|
| `A_ASSET_ADDITION_ID` | `bigint` | unique, not_null | [ADEMPIERE.A_ASSET_ADDITION.A_ASSET_ADDITION_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."a_asset_addition_id"` |
| `AD_CLIENT_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_ADDITION.AD_CLIENT_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` | not_null | [ADEMPIERE.A_ASSET_ADDITION.AD_ORG_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` | not_null | [ADEMPIERE.A_ASSET_ADDITION.ISACTIVE](../../../source/data-model/a/a_asset_addition.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_ADDITION.CREATED](../../../source/data-model/a/a_asset_addition.md) | `latest."created"` |
| `CREATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_ADDITION.CREATEDBY](../../../source/data-model/a/a_asset_addition.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_ADDITION.UPDATED](../../../source/data-model/a/a_asset_addition.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` | not_null | [ADEMPIERE.A_ASSET_ADDITION.UPDATEDBY](../../../source/data-model/a/a_asset_addition.md) | `latest."updatedby"` |
| `A_ASSET_ID` | `bigint` | not_null, relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | [ADEMPIERE.A_ASSET_ADDITION.A_ASSET_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."a_asset_id"` |
| `ASSETVALUEAMT` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_ADDITION.ASSETVALUEAMT](../../../source/data-model/a/a_asset_addition.md) | `latest."assetvalueamt"` |
| `C_INVOICELINE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.A_ASSET_ADDITION.C_INVOICELINE_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."c_invoiceline_id"` |
| `A_QTY_CURRENT` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_ADDITION.A_QTY_CURRENT](../../../source/data-model/a/a_asset_addition.md) | `latest."a_qty_current"` |
| `DESCRIPTION` | `varchar` |  | [ADEMPIERE.A_ASSET_ADDITION.DESCRIPTION](../../../source/data-model/a/a_asset_addition.md) | `latest."description"` |
| `GL_JOURNALBATCH_ID` | `bigint` | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID" | [ADEMPIERE.A_ASSET_ADDITION.GL_JOURNALBATCH_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."gl_journalbatch_id"` |
| `LINE` | `bigint` |  | [ADEMPIERE.A_ASSET_ADDITION.LINE](../../../source/data-model/a/a_asset_addition.md) | `latest."line"` |
| `POSTINGTYPE` | `varchar` | not_null, accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | [ADEMPIERE.A_ASSET_ADDITION.POSTINGTYPE](../../../source/data-model/a/a_asset_addition.md) | `latest."postingtype"` |
| `M_INOUTLINE_ID` | `bigint` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.A_ASSET_ADDITION.M_INOUTLINE_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."m_inoutline_id"` |
| `DOCUMENTNO` | `varchar` |  | [ADEMPIERE.A_ASSET_ADDITION.DOCUMENTNO](../../../source/data-model/a/a_asset_addition.md) | `latest."documentno"` |
| `C_INVOICE_ID` | `bigint` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.A_ASSET_ADDITION.C_INVOICE_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."c_invoice_id"` |
| `A_SOURCETYPE` | `varchar` | not_null, accepted values `IMP` Imported, `INV` Invoice, `JRN` Journal Entry, `MAN` Manual, `PRJ` Project | [ADEMPIERE.A_ASSET_ADDITION.A_SOURCETYPE](../../../source/data-model/a/a_asset_addition.md) | `latest."a_sourcetype"` |
| `A_CAPVSEXP` | `varchar` | not_null, accepted values `Cap` Capital, `Exp` Expense | [ADEMPIERE.A_ASSET_ADDITION.A_CAPVSEXP](../../../source/data-model/a/a_asset_addition.md) | `latest."a_capvsexp"` |
| `A_ASSET_ADDITION_UU` | `varchar` |  | [ADEMPIERE.A_ASSET_ADDITION.A_ASSET_ADDITION_UU](../../../source/data-model/a/a_asset_addition.md) | `latest."a_asset_addition_uu"` |
| `PROCESSED` | `boolean` | not_null | [ADEMPIERE.A_ASSET_ADDITION.PROCESSED](../../../source/data-model/a/a_asset_addition.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCSTATUS` | `varchar` | not_null, accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | [ADEMPIERE.A_ASSET_ADDITION.DOCSTATUS](../../../source/data-model/a/a_asset_addition.md) | `latest."docstatus"` |
| `DOCACTION` | `varchar` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | [ADEMPIERE.A_ASSET_ADDITION.DOCACTION](../../../source/data-model/a/a_asset_addition.md) | `latest."docaction"` |
| `A_CREATEASSET` | `boolean` | not_null | [ADEMPIERE.A_ASSET_ADDITION.A_CREATEASSET](../../../source/data-model/a/a_asset_addition.md) | `CASE latest."a_createasset" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISAPPROVED` | `boolean` | not_null | [ADEMPIERE.A_ASSET_ADDITION.ISAPPROVED](../../../source/data-model/a/a_asset_addition.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_MATCHINV_ID` | `bigint` | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID" | [ADEMPIERE.A_ASSET_ADDITION.M_MATCHINV_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."m_matchinv_id"` |
| `M_PRODUCT_ID` | `bigint` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.A_ASSET_ADDITION.M_PRODUCT_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."m_product_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.A_ASSET_ADDITION.M_ATTRIBUTESETINSTANCE_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."m_attributesetinstance_id"` |
| `M_LOCATOR_ID` | `bigint` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.A_ASSET_ADDITION.M_LOCATOR_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."m_locator_id"` |
| `C_CURRENCY_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | [ADEMPIERE.A_ASSET_ADDITION.C_CURRENCY_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."c_currency_id"` |
| `C_CONVERSIONTYPE_ID` | `bigint` | not_null, relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | [ADEMPIERE.A_ASSET_ADDITION.C_CONVERSIONTYPE_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."c_conversiontype_id"` |
| `ASSETSOURCEAMT` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_ADDITION.ASSETSOURCEAMT](../../../source/data-model/a/a_asset_addition.md) | `latest."assetsourceamt"` |
| `DELTAUSELIFEYEARS` | `bigint` | not_null | [ADEMPIERE.A_ASSET_ADDITION.DELTAUSELIFEYEARS](../../../source/data-model/a/a_asset_addition.md) | `latest."deltauselifeyears"` |
| `DELTAUSELIFEYEARS_F` | `bigint` | not_null | [ADEMPIERE.A_ASSET_ADDITION.DELTAUSELIFEYEARS_F](../../../source/data-model/a/a_asset_addition.md) | `latest."deltauselifeyears_f"` |
| `DATEDOC` | `timestamp(6)` | not_null | [ADEMPIERE.A_ASSET_ADDITION.DATEDOC](../../../source/data-model/a/a_asset_addition.md) | `latest."datedoc"` |
| `I_FIXEDASSET_ID` | `bigint` |  | [ADEMPIERE.A_ASSET_ADDITION.I_FIXEDASSET_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."i_fixedasset_id"` |
| `DATEACCT` | `timestamp(6)` |  | [ADEMPIERE.A_ASSET_ADDITION.DATEACCT](../../../source/data-model/a/a_asset_addition.md) | `latest."dateacct"` |
| `CURRENCYRATE` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_ADDITION.CURRENCYRATE](../../../source/data-model/a/a_asset_addition.md) | `latest."currencyrate"` |
| `A_ACCUMULATED_DEPR` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_ADDITION.A_ACCUMULATED_DEPR](../../../source/data-model/a/a_asset_addition.md) | `latest."a_accumulated_depr"` |
| `A_ACCUMULATED_DEPR_F` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_ADDITION.A_ACCUMULATED_DEPR_F](../../../source/data-model/a/a_asset_addition.md) | `latest."a_accumulated_depr_f"` |
| `C_PROJECT_ID` | `bigint` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.A_ASSET_ADDITION.C_PROJECT_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."c_project_id"` |
| `PROCESSING` | `boolean` |  | [ADEMPIERE.A_ASSET_ADDITION.PROCESSING](../../../source/data-model/a/a_asset_addition.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_ACCUMULATED_DEPR_ADJUST` | `boolean` | not_null | [ADEMPIERE.A_ASSET_ADDITION.A_ACCUMULATED_DEPR_ADJUST](../../../source/data-model/a/a_asset_addition.md) | `CASE latest."a_accumulated_depr_adjust" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ASSETAMTENTERED` | `decimal(38,10)` | not_null | [ADEMPIERE.A_ASSET_ADDITION.ASSETAMTENTERED](../../../source/data-model/a/a_asset_addition.md) | `latest."assetamtentered"` |
| `POSTED` | `boolean` | not_null | [ADEMPIERE.A_ASSET_ADDITION.POSTED](../../../source/data-model/a/a_asset_addition.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `A_PERIOD_START` | `bigint` | not_null | [ADEMPIERE.A_ASSET_ADDITION.A_PERIOD_START](../../../source/data-model/a/a_asset_addition.md) | `latest."a_period_start"` |
| `C_CHARGE_ID` | `bigint` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.A_ASSET_ADDITION.C_CHARGE_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."c_charge_id"` |
| `PROCESSEDON` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_ADDITION.PROCESSEDON](../../../source/data-model/a/a_asset_addition.md) | `latest."processedon"` |
| `A_SALVAGE_VALUE` | `decimal(38,10)` |  | [ADEMPIERE.A_ASSET_ADDITION.A_SALVAGE_VALUE](../../../source/data-model/a/a_asset_addition.md) | `latest."a_salvage_value"` |
| `C_DOCTYPE_ID` | `bigint` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.A_ASSET_ADDITION.C_DOCTYPE_ID](../../../source/data-model/a/a_asset_addition.md) | `latest."c_doctype_id"` |

## Tests

| Column | Test | Rule | Evidence |
|---|---|---|---|
| `A_ASSET_ADDITION_ID` | unique | primary-key | the source's primary key |
| `A_ASSET_ADDITION_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL |
| `CREATED` | not_null | not-null | the source column is NOT NULL |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL |
| `UPDATED` | not_null | not-null | the source column is NOT NULL |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | not_null | not-null | the source column is NOT NULL |
| `A_ASSET_ID` | relationships → ADEMPIERE__A_ASSET."A_ASSET_ID" | foreign-key | foreign key AASSET_AASSETADDITION |
| `ASSETVALUEAMT` | not_null | not-null | the source column is NOT NULL |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_AASSETADDITION |
| `A_QTY_CURRENT` | not_null | not-null | the source column is NOT NULL |
| `GL_JOURNALBATCH_ID` | relationships → ADEMPIERE__GL_JOURNALBATCH."GL_JOURNALBATCH_ID" | foreign-key | foreign key GLJOURNALBATCH_AASSETADDITION |
| `POSTINGTYPE` | not_null | not-null | the source column is NOT NULL |
| `POSTINGTYPE` | accepted values `A` Actual, `B` Budget, `E` Commitment, `R` Reservation, `S` Statistical | code-list | the application model's list (code-declared; the dictionary can add values) |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_AASSETADDITION |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_AASSETADDITION |
| `A_SOURCETYPE` | not_null | not-null | the source column is NOT NULL |
| `A_SOURCETYPE` | accepted values `IMP` Imported, `INV` Invoice, `JRN` Journal Entry, `MAN` Manual, `PRJ` Project | code-list | the application model's list (code-declared; the dictionary can add values) |
| `A_CAPVSEXP` | not_null | not-null | the source column is NOT NULL |
| `A_CAPVSEXP` | accepted values `Cap` Capital, `Exp` Expense | code-list | the application model's list (code-declared; the dictionary can add values) |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL |
| `DOCSTATUS` | accepted values `??` Unknown, `AP` Approved, `CL` Closed, `CO` Completed, `DR` Drafted, `IN` Invalid, `IP` In Progress, `NA` Not Approved, `RE` Reversed, `VO` Voided, `WC` Waiting Confirmation, `WP` Waiting Payment | code-list | the application model's list (code-declared; the dictionary can add values) |
| `DOCACTION` | accepted values `--` &lt;None&gt;, `AP` Approve, `CL` Close, `CO` Complete, `IN` Invalidate, `PO` Post, `PR` Prepare, `RA` Reverse - Accrual, `RC` Reverse - Correct, `RE` Re-activate, `RJ` Reject, `VO` Void, `WC` Wait Complete, `XL` Unlock | code-list | the application model's list (code-declared; the dictionary can add values) |
| `A_CREATEASSET` | not_null | not-null | the source column is NOT NULL |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL |
| `M_MATCHINV_ID` | relationships → ADEMPIERE__M_MATCHINV."M_MATCHINV_ID" | foreign-key | foreign key MMATCHINV_AASSETADDITION |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_AASSETADDITION |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRIBUTESETINSTANCE_AASSETAD |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_AASSETADDITION |
| `C_CURRENCY_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CURRENCY_ID` | relationships → ADEMPIERE__C_CURRENCY."C_CURRENCY_ID" | foreign-key | foreign key CCURRENCY_AASSETADDITION |
| `C_CONVERSIONTYPE_ID` | not_null | not-null | the source column is NOT NULL |
| `C_CONVERSIONTYPE_ID` | relationships → ADEMPIERE__C_CONVERSIONTYPE."C_CONVERSIONTYPE_ID" | foreign-key | foreign key CCONVERSIONTYPE_AASSETADDITION |
| `DELTAUSELIFEYEARS` | not_null | not-null | the source column is NOT NULL |
| `DELTAUSELIFEYEARS_F` | not_null | not-null | the source column is NOT NULL |
| `DATEDOC` | not_null | not-null | the source column is NOT NULL |
| `A_ACCUMULATED_DEPR` | not_null | not-null | the source column is NOT NULL |
| `A_ACCUMULATED_DEPR_F` | not_null | not-null | the source column is NOT NULL |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_AASSETADDITION |
| `A_ACCUMULATED_DEPR_ADJUST` | not_null | not-null | the source column is NOT NULL |
| `ASSETAMTENTERED` | not_null | not-null | the source column is NOT NULL |
| `POSTED` | not_null | not-null | the source column is NOT NULL |
| `A_PERIOD_START` | not_null | not-null | the source column is NOT NULL |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_AASSETADDITION |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_AASSETADDITION |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='A_ASSET_ADDITION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'A_ASSET_ADDITION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "A_ASSET_ADDITION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "A_ASSET_ADDITION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "A_ASSET_ID",
    "ASSETVALUEAMT",
    "C_INVOICELINE_ID",
    "A_QTY_CURRENT",
    "DESCRIPTION",
    "GL_JOURNALBATCH_ID",
    "LINE",
    "POSTINGTYPE",
    "M_INOUTLINE_ID",
    "DOCUMENTNO",
    "C_INVOICE_ID",
    "A_SOURCETYPE",
    "A_CAPVSEXP",
    "A_ASSET_ADDITION_UU",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "DOCSTATUS",
    "DOCACTION",
    case "A_CREATEASSET" when 'Y' then true when 'N' then false end as "A_CREATEASSET",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "M_MATCHINV_ID",
    "M_PRODUCT_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_LOCATOR_ID",
    "C_CURRENCY_ID",
    "C_CONVERSIONTYPE_ID",
    "ASSETSOURCEAMT",
    "DELTAUSELIFEYEARS",
    "DELTAUSELIFEYEARS_F",
    "DATEDOC",
    "I_FIXEDASSET_ID",
    "DATEACCT",
    "CURRENCYRATE",
    "A_ACCUMULATED_DEPR",
    "A_ACCUMULATED_DEPR_F",
    "C_PROJECT_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "A_ACCUMULATED_DEPR_ADJUST" when 'Y' then true when 'N' then false end as "A_ACCUMULATED_DEPR_ADJUST",
    "ASSETAMTENTERED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "A_PERIOD_START",
    "C_CHARGE_ID",
    "PROCESSEDON",
    "A_SALVAGE_VALUE",
    "C_DOCTYPE_ID",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
