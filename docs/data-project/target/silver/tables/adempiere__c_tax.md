---
title: "ADEMPIERE__C_TAX"
order: 717
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.d2005b
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_TAX

|  |  |
|---|---|
| Source | [ADEMPIERE.C_TAX](../../../source/tables/adempiere.c_tax.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_TAX` |
| Relation | `silver_ADEMPIERE.C_TAX` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_TAX.sql` |
| Materialized | table |
| Key | C_TAX_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_TAX_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_TAX.C_TAX_ID](../../../source/tables/adempiere.c_tax.md) | `latest."c_tax_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_TAX.AD_CLIENT_ID](../../../source/tables/adempiere.c_tax.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_TAX.AD_ORG_ID](../../../source/tables/adempiere.c_tax.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_TAX.ISACTIVE](../../../source/tables/adempiere.c_tax.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_TAX.CREATED](../../../source/tables/adempiere.c_tax.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_TAX.CREATEDBY](../../../source/tables/adempiere.c_tax.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_TAX.UPDATED](../../../source/tables/adempiere.c_tax.md) | `latest."updated"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.C_TAX.NAME](../../../source/tables/adempiere.c_tax.md) | `latest."name"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_TAX.UPDATEDBY](../../../source/tables/adempiere.c_tax.md) | `latest."updatedby"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_TAX.DESCRIPTION](../../../source/tables/adempiere.c_tax.md) | `latest."description"` |
| `TAXINDICATOR` | `varchar` | Tax Indicator to print on Invoices, etc. |  | [ADEMPIERE.C_TAX.TAXINDICATOR](../../../source/tables/adempiere.c_tax.md) | `latest."taxindicator"` |
| `ISDOCUMENTLEVEL` | `boolean` |  | not_null | [ADEMPIERE.C_TAX.ISDOCUMENTLEVEL](../../../source/tables/adempiere.c_tax.md) | `CASE latest."isdocumentlevel" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `VALIDFROM` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_TAX.VALIDFROM](../../../source/tables/adempiere.c_tax.md) | `latest."validfrom"` |
| `ISSUMMARY` | `boolean` |  | not_null | [ADEMPIERE.C_TAX.ISSUMMARY](../../../source/tables/adempiere.c_tax.md) | `CASE latest."issummary" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `REQUIRESTAXCERTIFICATE` | `boolean` |  | not_null | [ADEMPIERE.C_TAX.REQUIRESTAXCERTIFICATE](../../../source/tables/adempiere.c_tax.md) | `CASE latest."requirestaxcertificate" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `RATE` | `decimal(38,1)` |  | not_null | [ADEMPIERE.C_TAX.RATE](../../../source/tables/adempiere.c_tax.md) | `latest."rate"` |
| `PARENT_TAX_ID` | `bigint` |  | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | [ADEMPIERE.C_TAX.PARENT_TAX_ID](../../../source/tables/adempiere.c_tax.md) | `latest."parent_tax_id"` |
| `C_COUNTRY_ID` | `bigint` |  | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | [ADEMPIERE.C_TAX.C_COUNTRY_ID](../../../source/tables/adempiere.c_tax.md) | `latest."c_country_id"` |
| `C_REGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_REGION."C_REGION_ID" | [ADEMPIERE.C_TAX.C_REGION_ID](../../../source/tables/adempiere.c_tax.md) | `latest."c_region_id"` |
| `TO_COUNTRY_ID` | `bigint` |  | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | [ADEMPIERE.C_TAX.TO_COUNTRY_ID](../../../source/tables/adempiere.c_tax.md) | `latest."to_country_id"` |
| `TO_REGION_ID` | `bigint` |  | relationships → ADEMPIERE__C_REGION."C_REGION_ID" | [ADEMPIERE.C_TAX.TO_REGION_ID](../../../source/tables/adempiere.c_tax.md) | `latest."to_region_id"` |
| `C_TAXCATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | [ADEMPIERE.C_TAX.C_TAXCATEGORY_ID](../../../source/tables/adempiere.c_tax.md) | `latest."c_taxcategory_id"` |
| `ISDEFAULT` | `boolean` |  | not_null | [ADEMPIERE.C_TAX.ISDEFAULT](../../../source/tables/adempiere.c_tax.md) | `CASE latest."isdefault" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISTAXEXEMPT` | `boolean` |  | not_null | [ADEMPIERE.C_TAX.ISTAXEXEMPT](../../../source/tables/adempiere.c_tax.md) | `CASE latest."istaxexempt" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `SOPOTYPE` | `varchar` |  | not_null, accepted_values ['B', 'P', 'S'] | [ADEMPIERE.C_TAX.SOPOTYPE](../../../source/tables/adempiere.c_tax.md) | `latest."sopotype"` |
| `ISSALESTAX` | `boolean` |  | not_null | [ADEMPIERE.C_TAX.ISSALESTAX](../../../source/tables/adempiere.c_tax.md) | `CASE latest."issalestax" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `AD_RULE_ID` | `bigint` |  | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID" | [ADEMPIERE.C_TAX.AD_RULE_ID](../../../source/tables/adempiere.c_tax.md) | `latest."ad_rule_id"` |
| `C_TAX_UU` | `varchar` |  |  | [ADEMPIERE.C_TAX.C_TAX_UU](../../../source/tables/adempiere.c_tax.md) | `latest."c_tax_uu"` |
| `C_TAXPROVIDER_ID` | `bigint` |  | relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID" | [ADEMPIERE.C_TAX.C_TAXPROVIDER_ID](../../../source/tables/adempiere.c_tax.md) | `latest."c_taxprovider_id"` |
| `C_COUNTRYGROUPFROM_ID` | `bigint` |  | relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID" | [ADEMPIERE.C_TAX.C_COUNTRYGROUPFROM_ID](../../../source/tables/adempiere.c_tax.md) | `latest."c_countrygroupfrom_id"` |
| `C_COUNTRYGROUPTO_ID` | `bigint` |  | relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID" | [ADEMPIERE.C_TAX.C_COUNTRYGROUPTO_ID](../../../source/tables/adempiere.c_tax.md) | `latest."c_countrygroupto_id"` |
| `TAXPOSTINGINDICATOR` | `varchar` |  | accepted_values ['0', '1'] | [ADEMPIERE.C_TAX.TAXPOSTINGINDICATOR](../../../source/tables/adempiere.c_tax.md) | `latest."taxpostingindicator"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_TAX_ID` | unique | primary-key | the source's primary key | — |
| `C_TAX_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `ISDOCUMENTLEVEL` | not_null | not-null | the source column is NOT NULL | — |
| `VALIDFROM` | not_null | not-null | the source column is NOT NULL | — |
| `ISSUMMARY` | not_null | not-null | the source column is NOT NULL | — |
| `REQUIRESTAXCERTIFICATE` | not_null | not-null | the source column is NOT NULL | — |
| `RATE` | not_null | not-null | the source column is NOT NULL | — |
| `PARENT_TAX_ID` | relationships → ADEMPIERE__C_TAX."C_TAX_ID" | foreign-key | foreign key CTAX_PARENT | — |
| `C_COUNTRY_ID` | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | foreign-key | foreign key C_COUNTRY_C_TAX | — |
| `C_REGION_ID` | relationships → ADEMPIERE__C_REGION."C_REGION_ID" | foreign-key | foreign key C_REGION_C_TAX | — |
| `TO_COUNTRY_ID` | relationships → ADEMPIERE__C_COUNTRY."C_COUNTRY_ID" | foreign-key | foreign key C_COUNTRYTO_C_TAX | — |
| `TO_REGION_ID` | relationships → ADEMPIERE__C_REGION."C_REGION_ID" | foreign-key | foreign key C_REGIONTO_C_TAX | — |
| `C_TAXCATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAXCATEGORY_ID` | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | foreign-key | foreign key CTAXCATEGORY_CTAX | — |
| `ISDEFAULT` | not_null | not-null | the source column is NOT NULL | — |
| `ISTAXEXEMPT` | not_null | not-null | the source column is NOT NULL | — |
| `SOPOTYPE` | not_null | not-null | the source column is NOT NULL | — |
| `SOPOTYPE` | accepted_values ['B', 'P', 'S'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `ISSALESTAX` | not_null | not-null | the source column is NOT NULL | — |
| `AD_RULE_ID` | relationships → ADEMPIERE__AD_RULE."AD_RULE_ID" | foreign-key | foreign key ADRULE_CTAX | — |
| `C_TAXPROVIDER_ID` | relationships → ADEMPIERE__C_TAXPROVIDER."C_TAXPROVIDER_ID" | foreign-key | foreign key CTAXPROVIDER_CTAX | — |
| `C_COUNTRYGROUPFROM_ID` | relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID" | foreign-key | foreign key CCOUNTRYGROUPFROM_CTAX | — |
| `C_COUNTRYGROUPTO_ID` | relationships → ADEMPIERE__C_COUNTRYGROUP."C_COUNTRYGROUP_ID" | foreign-key | foreign key CCOUNTRYGROUPTO_CTAX | — |
| `TAXPOSTINGINDICATOR` | accepted_values ['0', '1'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_TAX') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_TAX') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_TAX_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_TAX_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "NAME",
    "UPDATEDBY",
    "DESCRIPTION",
    "TAXINDICATOR",
    case "ISDOCUMENTLEVEL" when 'Y' then true when 'N' then false end as "ISDOCUMENTLEVEL",
    "VALIDFROM",
    case "ISSUMMARY" when 'Y' then true when 'N' then false end as "ISSUMMARY",
    case "REQUIRESTAXCERTIFICATE" when 'Y' then true when 'N' then false end as "REQUIRESTAXCERTIFICATE",
    "RATE",
    "PARENT_TAX_ID",
    "C_COUNTRY_ID",
    "C_REGION_ID",
    "TO_COUNTRY_ID",
    "TO_REGION_ID",
    "C_TAXCATEGORY_ID",
    case "ISDEFAULT" when 'Y' then true when 'N' then false end as "ISDEFAULT",
    case "ISTAXEXEMPT" when 'Y' then true when 'N' then false end as "ISTAXEXEMPT",
    "SOPOTYPE",
    case "ISSALESTAX" when 'Y' then true when 'N' then false end as "ISSALESTAX",
    "AD_RULE_ID",
    "C_TAX_UU",
    "C_TAXPROVIDER_ID",
    "C_COUNTRYGROUPFROM_ID",
    "C_COUNTRYGROUPTO_ID",
    "TAXPOSTINGINDICATOR",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
