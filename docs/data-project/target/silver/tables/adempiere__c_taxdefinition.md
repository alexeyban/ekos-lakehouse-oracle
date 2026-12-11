---
title: "ADEMPIERE__C_TAXDEFINITION"
order: 724
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.b39160
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_TAXDEFINITION

|  |  |
|---|---|
| Source | [ADEMPIERE.C_TAXDEFINITION](../../../source/tables/adempiere.c_taxdefinition.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_TAXDEFINITION` |
| Relation | `silver_ADEMPIERE.C_TAXDEFINITION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_TAXDEFINITION.sql` |
| Materialized | table |
| Key | C_TAXDEFINITION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `VALIDFROM` | `timestamp(6)` |  |  | [ADEMPIERE.C_TAXDEFINITION.VALIDFROM](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."validfrom"` |
| `VALIDTO` | `timestamp(6)` |  |  | [ADEMPIERE.C_TAXDEFINITION.VALIDTO](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."validto"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_TAXDEFINITION.NAME](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."name"` |
| `C_BP_GROUP_ID` | `bigint` |  | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | [ADEMPIERE.C_TAXDEFINITION.C_BP_GROUP_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."c_bp_group_id"` |
| `C_BPARTNER_ID` | `bigint` |  | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | [ADEMPIERE.C_TAXDEFINITION.C_BPARTNER_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."c_bpartner_id"` |
| `C_TAXBASE_ID` | `bigint` |  | relationships → ADEMPIERE__C_TAXBASE."C_TAXBASE_ID" | [ADEMPIERE.C_TAXDEFINITION.C_TAXBASE_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."c_taxbase_id"` |
| `C_TAXCATEGORY_ID` | `bigint` |  | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | [ADEMPIERE.C_TAXDEFINITION.C_TAXCATEGORY_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."c_taxcategory_id"` |
| `C_TAXDEFINITION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_TAXDEFINITION.C_TAXDEFINITION_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."c_taxdefinition_id"` |
| `C_TAXGROUP_ID` | `bigint` |  | relationships → ADEMPIERE__C_TAXGROUP."C_TAXGROUP_ID" | [ADEMPIERE.C_TAXDEFINITION.C_TAXGROUP_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."c_taxgroup_id"` |
| `C_TAXTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__C_TAXTYPE."C_TAXTYPE_ID" | [ADEMPIERE.C_TAXDEFINITION.C_TAXTYPE_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."c_taxtype_id"` |
| `C_TAX_ID` | `bigint` |  | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | [ADEMPIERE.C_TAXDEFINITION.C_TAX_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."c_tax_id"` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_TAXDEFINITION.CREATED](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_TAXDEFINITION.CREATEDBY](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."createdby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_TAXDEFINITION.DESCRIPTION](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.C_TAXDEFINITION.HELP](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."help"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_TAXDEFINITION.ISACTIVE](../../../source/tables/adempiere.c_taxdefinition.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISINVOICED` | `boolean` |  |  | [ADEMPIERE.C_TAXDEFINITION.ISINVOICED](../../../source/tables/adempiere.c_taxdefinition.md) | `CASE latest."isinvoiced" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.C_TAXDEFINITION.M_PRODUCT_CATEGORY_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."m_product_category_id"` |
| `M_PRODUCT_ID` | `bigint` |  | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_TAXDEFINITION.M_PRODUCT_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."m_product_id"` |
| `MAXTAXABLE` | `bigint` |  |  | [ADEMPIERE.C_TAXDEFINITION.MAXTAXABLE](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."maxtaxable"` |
| `MINTAXABLE` | `bigint` |  |  | [ADEMPIERE.C_TAXDEFINITION.MINTAXABLE](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."mintaxable"` |
| `SEQNO` | `bigint` |  |  | [ADEMPIERE.C_TAXDEFINITION.SEQNO](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."seqno"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_TAXDEFINITION.UPDATED](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_TAXDEFINITION.UPDATEDBY](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."updatedby"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_TAXDEFINITION.AD_CLIENT_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."ad_client_id"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.C_TAXDEFINITION.VALUE](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."value"` |
| `AD_ORGTYPE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID" | [ADEMPIERE.C_TAXDEFINITION.AD_ORGTYPE_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."ad_orgtype_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_TAXDEFINITION.AD_ORG_ID](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."ad_org_id"` |
| `C_TAXDEFINITION_UU` | `varchar` |  |  | [ADEMPIERE.C_TAXDEFINITION.C_TAXDEFINITION_UU](../../../source/tables/adempiere.c_taxdefinition.md) | `latest."c_taxdefinition_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `C_BP_GROUP_ID` | relationships → ADEMPIERE__C_BP_GROUP."C_BP_GROUP_ID" | foreign-key | foreign key CBPGROUP_CTAXDEFINITION | — |
| `C_BPARTNER_ID` | relationships → ADEMPIERE__C_BPARTNER."C_BPARTNER_ID" | foreign-key | foreign key CBPARTNER_CTAXDEFINITION | — |
| `C_TAXBASE_ID` | relationships → ADEMPIERE__C_TAXBASE."C_TAXBASE_ID" | foreign-key | foreign key CTAXBASE_CTAXDEFINITION | — |
| `C_TAXCATEGORY_ID` | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | foreign-key | foreign key CTAXCATEGORY_CTAXDEFINITION | — |
| `C_TAXDEFINITION_ID` | unique | primary-key | the source's primary key | — |
| `C_TAXDEFINITION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAXGROUP_ID` | relationships → ADEMPIERE__C_TAXGROUP."C_TAXGROUP_ID" | foreign-key | foreign key CTAXGROUP_CTAXDEFINITION | — |
| `C_TAXTYPE_ID` | relationships → ADEMPIERE__C_TAXTYPE."C_TAXTYPE_ID" | foreign-key | foreign key CTAXTYPE_CTAXDEFINITION | — |
| `C_TAX_ID` | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | foreign-key | foreign key CTAX_CTAXDEFINITION | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODUCTCATEGORY_CTAXDEFINITIO | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CTAXDEFINITION | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORGTYPE_ID` | relationships → ADEMPIERE__AD_ORGTYPE."AD_ORGTYPE_ID" | foreign-key | foreign key ADORGTYPE_CTAXDEFINITION | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_TAXDEFINITION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_TAXDEFINITION') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_TAXDEFINITION_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "VALIDFROM",
    "VALIDTO",
    "NAME",
    "C_BP_GROUP_ID",
    "C_BPARTNER_ID",
    "C_TAXBASE_ID",
    "C_TAXCATEGORY_ID",
    "C_TAXDEFINITION_ID",
    "C_TAXGROUP_ID",
    "C_TAXTYPE_ID",
    "C_TAX_ID",
    "CREATED",
    "CREATEDBY",
    "DESCRIPTION",
    "HELP",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    case "ISINVOICED" when 'Y' then true when 'N' then false end as "ISINVOICED",
    "M_PRODUCT_CATEGORY_ID",
    "M_PRODUCT_ID",
    "MAXTAXABLE",
    "MINTAXABLE",
    "SEQNO",
    "UPDATED",
    "UPDATEDBY",
    "AD_CLIENT_ID",
    "VALUE",
    "AD_ORGTYPE_ID",
    "AD_ORG_ID",
    "C_TAXDEFINITION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
