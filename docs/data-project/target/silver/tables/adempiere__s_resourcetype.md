---
title: "ADEMPIERE__S_RESOURCETYPE"
order: 1014
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.d4a6d4
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__S_RESOURCETYPE

|  |  |
|---|---|
| Source | [ADEMPIERE.S_RESOURCETYPE](../../../source/tables/adempiere.s_resourcetype.md) |
| Bronze | `bronze_idem_ADEMPIERE.S_RESOURCETYPE` |
| Relation | `silver_ADEMPIERE.S_RESOURCETYPE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__S_RESOURCETYPE.sql` |
| Materialized | table |
| Key | S_RESOURCETYPE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `S_RESOURCETYPE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.S_RESOURCETYPE.S_RESOURCETYPE_ID](../../../source/tables/adempiere.s_resourcetype.md) | `latest."s_resourcetype_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.AD_CLIENT_ID](../../../source/tables/adempiere.s_resourcetype.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.AD_ORG_ID](../../../source/tables/adempiere.s_resourcetype.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ISACTIVE](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.CREATED](../../../source/tables/adempiere.s_resourcetype.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.CREATEDBY](../../../source/tables/adempiere.s_resourcetype.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.UPDATED](../../../source/tables/adempiere.s_resourcetype.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.UPDATEDBY](../../../source/tables/adempiere.s_resourcetype.md) | `latest."updatedby"` |
| `VALUE` | `varchar` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.VALUE](../../../source/tables/adempiere.s_resourcetype.md) | `latest."value"` |
| `NAME` | `varchar` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.NAME](../../../source/tables/adempiere.s_resourcetype.md) | `latest."name"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.S_RESOURCETYPE.DESCRIPTION](../../../source/tables/adempiere.s_resourcetype.md) | `latest."description"` |
| `ISSINGLEASSIGNMENT` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ISSINGLEASSIGNMENT](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."issingleassignment" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `C_UOM_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_UOM."C_UOM_ID" | [ADEMPIERE.S_RESOURCETYPE.C_UOM_ID](../../../source/tables/adempiere.s_resourcetype.md) | `latest."c_uom_id"` |
| `ALLOWUOMFRACTIONS` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ALLOWUOMFRACTIONS](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."allowuomfractions" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `TIMESLOTSTART` | `timestamp(6)` |  |  | [ADEMPIERE.S_RESOURCETYPE.TIMESLOTSTART](../../../source/tables/adempiere.s_resourcetype.md) | `latest."timeslotstart"` |
| `TIMESLOTEND` | `timestamp(6)` |  |  | [ADEMPIERE.S_RESOURCETYPE.TIMESLOTEND](../../../source/tables/adempiere.s_resourcetype.md) | `latest."timeslotend"` |
| `ISTIMESLOT` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ISTIMESLOT](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."istimeslot" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ISDATESLOT` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ISDATESLOT](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."isdateslot" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ONSUNDAY` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ONSUNDAY](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."onsunday" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ONMONDAY` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ONMONDAY](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."onmonday" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ONTUESDAY` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ONTUESDAY](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."ontuesday" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ONWEDNESDAY` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ONWEDNESDAY](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."onwednesday" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ONTHURSDAY` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ONTHURSDAY](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."onthursday" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ONFRIDAY` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ONFRIDAY](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."onfriday" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `ONSATURDAY` | `boolean` |  | not_null | [ADEMPIERE.S_RESOURCETYPE.ONSATURDAY](../../../source/tables/adempiere.s_resourcetype.md) | `CASE latest."onsaturday" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `M_PRODUCT_CATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | [ADEMPIERE.S_RESOURCETYPE.M_PRODUCT_CATEGORY_ID](../../../source/tables/adempiere.s_resourcetype.md) | `latest."m_product_category_id"` |
| `C_TAXCATEGORY_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | [ADEMPIERE.S_RESOURCETYPE.C_TAXCATEGORY_ID](../../../source/tables/adempiere.s_resourcetype.md) | `latest."c_taxcategory_id"` |
| `CHARGEABLEQTY` | `decimal(38,0)` |  |  | [ADEMPIERE.S_RESOURCETYPE.CHARGEABLEQTY](../../../source/tables/adempiere.s_resourcetype.md) | `latest."chargeableqty"` |
| `S_RESOURCETYPE_UU` | `varchar` |  |  | [ADEMPIERE.S_RESOURCETYPE.S_RESOURCETYPE_UU](../../../source/tables/adempiere.s_resourcetype.md) | `latest."s_resourcetype_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `S_RESOURCETYPE_ID` | unique | primary-key | the source's primary key | — |
| `S_RESOURCETYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `VALUE` | not_null | not-null | the source column is NOT NULL | — |
| `NAME` | not_null | not-null | the source column is NOT NULL | — |
| `ISSINGLEASSIGNMENT` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_UOM_ID` | relationships → ADEMPIERE__C_UOM."C_UOM_ID" | foreign-key | foreign key CUOM_SRESOURCETYPE | — |
| `ALLOWUOMFRACTIONS` | not_null | not-null | the source column is NOT NULL | — |
| `ISTIMESLOT` | not_null | not-null | the source column is NOT NULL | — |
| `ISDATESLOT` | not_null | not-null | the source column is NOT NULL | — |
| `ONSUNDAY` | not_null | not-null | the source column is NOT NULL | — |
| `ONMONDAY` | not_null | not-null | the source column is NOT NULL | — |
| `ONTUESDAY` | not_null | not-null | the source column is NOT NULL | — |
| `ONWEDNESDAY` | not_null | not-null | the source column is NOT NULL | — |
| `ONTHURSDAY` | not_null | not-null | the source column is NOT NULL | — |
| `ONFRIDAY` | not_null | not-null | the source column is NOT NULL | — |
| `ONSATURDAY` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_CATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_CATEGORY_ID` | relationships → ADEMPIERE__M_PRODUCT_CATEGORY."M_PRODUCT_CATEGORY_ID" | foreign-key | foreign key MPRODCATEGORY_SRESOURCETYPE | — |
| `C_TAXCATEGORY_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_TAXCATEGORY_ID` | relationships → ADEMPIERE__C_TAXCATEGORY."C_TAXCATEGORY_ID" | foreign-key | foreign key CTAXCATEGORY_SRESOURCETYPE | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='S_RESOURCETYPE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'S_RESOURCETYPE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "S_RESOURCETYPE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "S_RESOURCETYPE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "VALUE",
    "NAME",
    "DESCRIPTION",
    case "ISSINGLEASSIGNMENT" when 'Y' then true when 'N' then false end as "ISSINGLEASSIGNMENT",
    "C_UOM_ID",
    case "ALLOWUOMFRACTIONS" when 'Y' then true when 'N' then false end as "ALLOWUOMFRACTIONS",
    "TIMESLOTSTART",
    "TIMESLOTEND",
    case "ISTIMESLOT" when 'Y' then true when 'N' then false end as "ISTIMESLOT",
    case "ISDATESLOT" when 'Y' then true when 'N' then false end as "ISDATESLOT",
    case "ONSUNDAY" when 'Y' then true when 'N' then false end as "ONSUNDAY",
    case "ONMONDAY" when 'Y' then true when 'N' then false end as "ONMONDAY",
    case "ONTUESDAY" when 'Y' then true when 'N' then false end as "ONTUESDAY",
    case "ONWEDNESDAY" when 'Y' then true when 'N' then false end as "ONWEDNESDAY",
    case "ONTHURSDAY" when 'Y' then true when 'N' then false end as "ONTHURSDAY",
    case "ONFRIDAY" when 'Y' then true when 'N' then false end as "ONFRIDAY",
    case "ONSATURDAY" when 'Y' then true when 'N' then false end as "ONSATURDAY",
    "M_PRODUCT_CATEGORY_ID",
    "C_TAXCATEGORY_ID",
    "CHARGEABLEQTY",
    "S_RESOURCETYPE_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
