---
title: "ADEMPIERE__C_PROJECTISSUE"
order: 680
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.212b06
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__C_PROJECTISSUE

|  |  |
|---|---|
| Source | [ADEMPIERE.C_PROJECTISSUE](../../../source/tables/adempiere.c_projectissue.md) |
| Bronze | `bronze_idem_ADEMPIERE.C_PROJECTISSUE` |
| Relation | `silver_ADEMPIERE.C_PROJECTISSUE` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__C_PROJECTISSUE.sql` |
| Materialized | table |
| Key | C_PROJECTISSUE_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `C_PROJECTISSUE_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.C_PROJECTISSUE.C_PROJECTISSUE_ID](../../../source/tables/adempiere.c_projectissue.md) | `latest."c_projectissue_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.AD_CLIENT_ID](../../../source/tables/adempiere.c_projectissue.md) | `latest."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.AD_ORG_ID](../../../source/tables/adempiere.c_projectissue.md) | `latest."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.ISACTIVE](../../../source/tables/adempiere.c_projectissue.md) | `CASE latest."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.CREATED](../../../source/tables/adempiere.c_projectissue.md) | `latest."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.CREATEDBY](../../../source/tables/adempiere.c_projectissue.md) | `latest."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.UPDATED](../../../source/tables/adempiere.c_projectissue.md) | `latest."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.UPDATEDBY](../../../source/tables/adempiere.c_projectissue.md) | `latest."updatedby"` |
| `C_PROJECT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | [ADEMPIERE.C_PROJECTISSUE.C_PROJECT_ID](../../../source/tables/adempiere.c_projectissue.md) | `latest."c_project_id"` |
| `LINE` | `bigint` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.LINE](../../../source/tables/adempiere.c_projectissue.md) | `latest."line"` |
| `M_PRODUCT_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | [ADEMPIERE.C_PROJECTISSUE.M_PRODUCT_ID](../../../source/tables/adempiere.c_projectissue.md) | `latest."m_product_id"` |
| `M_ATTRIBUTESETINSTANCE_ID` | `bigint` |  | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | [ADEMPIERE.C_PROJECTISSUE.M_ATTRIBUTESETINSTANCE_ID](../../../source/tables/adempiere.c_projectissue.md) | `latest."m_attributesetinstance_id"` |
| `M_LOCATOR_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | [ADEMPIERE.C_PROJECTISSUE.M_LOCATOR_ID](../../../source/tables/adempiere.c_projectissue.md) | `latest."m_locator_id"` |
| `MOVEMENTQTY` | `decimal(38,10)` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.MOVEMENTQTY](../../../source/tables/adempiere.c_projectissue.md) | `latest."movementqty"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.C_PROJECTISSUE.DESCRIPTION](../../../source/tables/adempiere.c_projectissue.md) | `latest."description"` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.PROCESSED](../../../source/tables/adempiere.c_projectissue.md) | `CASE latest."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.POSTED](../../../source/tables/adempiere.c_projectissue.md) | `CASE latest."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `MOVEMENTDATE` | `timestamp(6)` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.MOVEMENTDATE](../../../source/tables/adempiere.c_projectissue.md) | `latest."movementdate"` |
| `S_TIMEEXPENSELINE_ID` | `bigint` |  | relationships → ADEMPIERE__S_TIMEEXPENSELINE."S_TIMEEXPENSELINE_ID" | [ADEMPIERE.C_PROJECTISSUE.S_TIMEEXPENSELINE_ID](../../../source/tables/adempiere.c_projectissue.md) | `latest."s_timeexpenseline_id"` |
| `M_INOUTLINE_ID` | `bigint` |  | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | [ADEMPIERE.C_PROJECTISSUE.M_INOUTLINE_ID](../../../source/tables/adempiere.c_projectissue.md) | `latest."m_inoutline_id"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.C_PROJECTISSUE.PROCESSING](../../../source/tables/adempiere.c_projectissue.md) | `CASE latest."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSEDON` | `decimal(38,10)` |  |  | [ADEMPIERE.C_PROJECTISSUE.PROCESSEDON](../../../source/tables/adempiere.c_projectissue.md) | `latest."processedon"` |
| `C_PROJECTISSUE_UU` | `varchar` |  |  | [ADEMPIERE.C_PROJECTISSUE.C_PROJECTISSUE_UU](../../../source/tables/adempiere.c_projectissue.md) | `latest."c_projectissue_uu"` |
| `REVERSAL_ID` | `bigint` |  | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" | [ADEMPIERE.C_PROJECTISSUE.REVERSAL_ID](../../../source/tables/adempiere.c_projectissue.md) | `latest."reversal_id"` |
| `ISAPPROVED` | `boolean` |  | not_null | [ADEMPIERE.C_PROJECTISSUE.ISAPPROVED](../../../source/tables/adempiere.c_projectissue.md) | `CASE latest."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DOCACTION` | `varchar` |  | not_null, accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | [ADEMPIERE.C_PROJECTISSUE.DOCACTION](../../../source/tables/adempiere.c_projectissue.md) | `latest."docaction"` |
| `DOCSTATUS` | `varchar` |  | not_null, accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | [ADEMPIERE.C_PROJECTISSUE.DOCSTATUS](../../../source/tables/adempiere.c_projectissue.md) | `latest."docstatus"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `C_PROJECTISSUE_ID` | unique | primary-key | the source's primary key | — |
| `C_PROJECTISSUE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_PROJECT_ID` | relationships → ADEMPIERE__C_PROJECT."C_PROJECT_ID" | foreign-key | foreign key CPROJECT_CPROJECTISSUE | — |
| `LINE` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRODUCT_ID` | relationships → ADEMPIERE__M_PRODUCT."M_PRODUCT_ID" | foreign-key | foreign key MPRODUCT_CPROJECTISSUE | — |
| `M_ATTRIBUTESETINSTANCE_ID` | relationships → ADEMPIERE__M_ATTRIBUTESETINSTANCE."M_ATTRIBUTESETINSTANCE_ID" | foreign-key | foreign key MATTRSETINST_CPROJECTISSUE | — |
| `M_LOCATOR_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_LOCATOR_ID` | relationships → ADEMPIERE__M_LOCATOR."M_LOCATOR_ID" | foreign-key | foreign key MLOCATOR_CPROJECTISSUE | — |
| `MOVEMENTQTY` | not_null | not-null | the source column is NOT NULL | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `POSTED` | not_null | not-null | the source column is NOT NULL | — |
| `MOVEMENTDATE` | not_null | not-null | the source column is NOT NULL | — |
| `S_TIMEEXPENSELINE_ID` | relationships → ADEMPIERE__S_TIMEEXPENSELINE."S_TIMEEXPENSELINE_ID" | foreign-key | foreign key STIMEEXPLINE_CPROJECTISSUE | — |
| `M_INOUTLINE_ID` | relationships → ADEMPIERE__M_INOUTLINE."M_INOUTLINE_ID" | foreign-key | foreign key MINOUTLINE_CPROJECTISSUE | — |
| `REVERSAL_ID` | relationships → ADEMPIERE__C_PROJECTISSUE."C_PROJECTISSUE_ID" | foreign-key | foreign key REVERSAL_CPROJECTISSUE | — |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL | — |
| `DOCSTATUS` | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='C_PROJECTISSUE') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'C_PROJECTISSUE') }}
),

latest as (
    select
        *,
        row_number() over (
            partition by "C_PROJECTISSUE_ID"
            order by "_ekos_loaded_at" desc
        ) as "_ekos_rn"
    from bronze
)

select
    "C_PROJECTISSUE_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "C_PROJECT_ID",
    "LINE",
    "M_PRODUCT_ID",
    "M_ATTRIBUTESETINSTANCE_ID",
    "M_LOCATOR_ID",
    "MOVEMENTQTY",
    "DESCRIPTION",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "MOVEMENTDATE",
    "S_TIMEEXPENSELINE_ID",
    "M_INOUTLINE_ID",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    "PROCESSEDON",
    "C_PROJECTISSUE_UU",
    "REVERSAL_ID",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "DOCACTION",
    "DOCSTATUS",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from latest
where "_ekos_rn" = 1 and "_ekos_op" != 'delete'
```
