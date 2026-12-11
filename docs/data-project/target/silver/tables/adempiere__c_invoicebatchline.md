---
title: "ADEMPIERE__C_INVOICEBATCHLINE"
order: 637
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.8ac120
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_INVOICEBATCHLINE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_INVOICEBATCHLINE](../../../source/tables/adempiere.c_invoicebatchline.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_INVOICEBATCHLINE` |
| Relation | `silver_ADEMPIERE.C_INVOICEBATCHLINE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_INVOICEBATCHLINE.sql` |
| Materialized | table |
| Key | C_INVOICEBATCHLINE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_INVOICEBATCHLINE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_INVOICEBATCHLINE.C_INVOICEBATCHLINE_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_invoicebatchline_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.AD_CLIENT_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.AD_ORG_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.ISACTIVE](../../../source/tables/adempiere.c_invoicebatchline.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.CREATED](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.CREATEDBY](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.UPDATED](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.UPDATEDBY](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."updatedby"` |
| `C_INVOICEBATCH_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_INVOICEBATCH."C_INVOICEBATCH_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.C_INVOICEBATCH_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_invoicebatch_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.LINE](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."line"` |
| `C_DOCTYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.C_DOCTYPE_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_doctype_id"` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.DOCUMENTNO](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."documentno"` |
| `DATEINVOICED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.DATEINVOICED](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."dateinvoiced"` |
| `DATEACCT` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.DATEACCT](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."dateacct"` |
| `C_BPARTNER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.C_BPARTNER_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_bpartner_id"` |
| `C_BPARTNER_LOCATION_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.C_BPARTNER_LOCATION_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_bpartner_location_id"` |
| `AD_USER_ID` | `bigint` |  | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.AD_USER_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."ad_user_id"` |
| `C_CHARGE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.C_CHARGE_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_charge_id"` |
| `QTYENTERED` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.QTYENTERED](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."qtyentered"` |
| `PRICEENTERED` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.PRICEENTERED](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."priceentered"` |
| `ISTAXINCLUDED` | `boolean` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.ISTAXINCLUDED](../../../source/tables/adempiere.c_invoicebatchline.md) | `CASE bronze."istaxincluded" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `LINENETAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.LINENETAMT](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."linenetamt"` |
| `C_TAX_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_TAX."C_TAX_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.C_TAX_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_tax_id"` |
| `TAXAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.TAXAMT](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."taxamt"` |
| `LINETOTALAMT` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.LINETOTALAMT](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."linetotalamt"` |
| `C_PROJECT_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.C_PROJECT_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_project_id"` |
| `C_ACTIVITY_ID` | `bigint` |  | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.C_ACTIVITY_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_activity_id"` |
| `AD_ORGTRX_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.AD_ORGTRX_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."ad_orgtrx_id"` |
| `USER1_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.USER1_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."user1_id"` |
| `USER2_ID` | `bigint` |  | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.USER2_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."user2_id"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_INVOICEBATCHLINE.PROCESSED](../../../source/tables/adempiere.c_invoicebatchline.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_INVOICE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.C_INVOICE_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_invoice_id"` |
| `C_INVOICELINE_ID` | `bigint` |  | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | [ADEMPIERE.C_INVOICEBATCHLINE.C_INVOICELINE_ID](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_invoiceline_id"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_INVOICEBATCHLINE.DESCRIPTION](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."description"` |
| `C_INVOICEBATCHLINE_UU` | `varchar` |  |  | [ADEMPIERE.C_INVOICEBATCHLINE.C_INVOICEBATCHLINE_UU](../../../source/tables/adempiere.c_invoicebatchline.md) | `bronze."c_invoicebatchline_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_INVOICEBATCHLINE_ID` | unique | primary-key | the source's primary key | — |
| `C_INVOICEBATCHLINE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORG_CINVOICEBATCHLINE | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_INVOICEBATCH_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_INVOICEBATCH_ID` | relationships → ADEMPIERE__C_INVOICEBATCH."C_INVOICEBATCH_ID" | foreign-key | foreign key CINVOICEBATCH_CINVOICEBLINE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_CINVOICEBATCHLINE | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |
| `DATEINVOICED` | not_null | not-null | the source column is NOT NULL | — |
| `DATEACCT` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CINVOICEBATCHLINE | — |
| `C_BPARTNER_LOCATION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_BPARTNER_LOCATION_ID` | relationships → ADEMPIERE__C_BPARTNER_LOCATION."C_BPARTNER_LOCATION_ID" | foreign-key | foreign key CBPLOCATION_CINVOICEBLINE | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_CINVOICEBATCHLINE | — |
| `C_CHARGE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_CHARGE_ID` | relationships → ADEMPIERE__C_CHARGE."C_CHARGE_ID" | foreign-key | foreign key CCHARGE_CINVOICEBATCHLINE | — |
| `QTYENTERED` | not_null | not-null | the source column is NOT NULL | — |
| `PRICEENTERED` | not_null | not-null | the source column is NOT NULL | — |
| `ISTAXINCLUDED` | not_null | not-null | the source column is NOT NULL | — |
| `LINENETAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAX_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAX_ID` | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | foreign-key | foreign key CTAX_CINVOICEBATCHLINE | — |
| `TAXAMT` | not_null | not-null | the source column is NOT NULL | — |
| `LINETOTALAMT` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CINVOICEBATCHLINE | — |
| `C_ACTIVITY_ID` | relationships → ADEMPIERE__C_ACTIVITY."C_ACTIVITY_ID" | foreign-key | foreign key CACTIVITY_CINVOICEBATCHLINE | — |
| `AD_ORGTRX_ID` | relationships → ADEMPIERE__AD_ORG."AD_ORG_ID" | foreign-key | foreign key ADORGTRX_CINVOICEBATCHLINE | — |
| `USER1_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEU1_CINVOICEBLINE | — |
| `USER2_ID` | relationships → ADEMPIERE__C_ELEMENTVALUE."C_ELEMENTVALUE_ID" | foreign-key | foreign key CELEMENTVALUEU2_CINVOICEBLINE | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `C_INVOICE_ID` | relationships → ADEMPIERE__C_INVOICE."C_INVOICE_ID" | foreign-key | foreign key CINVOICE_CINVOICEBATCHLINE | — |
| `C_INVOICELINE_ID` | relationships → ADEMPIERE__C_INVOICELINE."C_INVOICELINE_ID" | foreign-key | foreign key CINVOICELINE_CINVOICEBLINE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_INVOICEBATCHLINE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_INVOICEBATCHLINE') }}
)

select
    "C_INVOICEBATCHLINE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_INVOICEBATCH_ID",
    "LINE",
    "C_DOCTYPE_ID",
    "DOCUMENTNO",
    "DATEINVOICED",
    "DATEACCT",
    "C_BPARTNER_ID",
    "C_BPARTNER_LOCATION_ID",
    "AD_USER_ID",
    "C_CHARGE_ID",
    "QTYENTERED",
    "PRICEENTERED",
    case "ISTAXINCLUDED" when 'Y' then true when 'N' then false end as "ISTAXINCLUDED",
    "LINENETAMT",
    "C_TAX_ID",
    "TAXAMT",
    "LINETOTALAMT",
    "C_PROJECT_ID",
    "C_ACTIVITY_ID",
    "AD_ORGTRX_ID",
    "USER1_ID",
    "USER2_ID",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    "C_INVOICE_ID",
    "C_INVOICELINE_ID",
    "DESCRIPTION",
    "C_INVOICEBATCHLINE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
