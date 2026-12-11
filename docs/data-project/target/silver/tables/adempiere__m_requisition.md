---
title: "ADEMPIERE__M_REQUISITION"
order: 901
ekos_generated: true
doc_id: DM-TGT-PHY
purpose: "Bronze, silver and gold tables as built, with types, keys, partitions and tests."
owner: "Data Engineer"
status: generated
version: 1.0c8c6a
last_updated: 2026-11-08T15:03:16Z
ledger_commit: 64614ad829e4
source_revision: 3355eb5fc940
ekos_docs_profile: data-project@1
---

# ADEMPIERE__M_REQUISITION

|  |  |
|---|---|
| Source | [ADEMPIERE.M_REQUISITION](../../../source/tables/adempiere.m_requisition.md) |
| Bronze | `bronze_idem_ADEMPIERE.M_REQUISITION` |
| Relation | `silver_ADEMPIERE.M_REQUISITION` |
| File | `dbt/models/silver/ADEMPIERE/ADEMPIERE__M_REQUISITION.sql` |
| Materialized | table |
| Key | M_REQUISITION_ID |

## Columns

| Column | Type | Description | Tests | From source | Transform |
|---|---|---|---|---|---|
| `M_REQUISITION_ID` | `bigint` |  | unique, not_null | [ADEMPIERE.M_REQUISITION.M_REQUISITION_ID](../../../source/tables/adempiere.m_requisition.md) | `bronze."m_requisition_id"` |
| `AD_CLIENT_ID` | `bigint` |  | not_null | [ADEMPIERE.M_REQUISITION.AD_CLIENT_ID](../../../source/tables/adempiere.m_requisition.md) | `bronze."ad_client_id"` |
| `AD_ORG_ID` | `bigint` |  | not_null | [ADEMPIERE.M_REQUISITION.AD_ORG_ID](../../../source/tables/adempiere.m_requisition.md) | `bronze."ad_org_id"` |
| `ISACTIVE` | `boolean` |  | not_null | [ADEMPIERE.M_REQUISITION.ISACTIVE](../../../source/tables/adempiere.m_requisition.md) | `CASE bronze."isactive" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `CREATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_REQUISITION.CREATED](../../../source/tables/adempiere.m_requisition.md) | `bronze."created"` |
| `CREATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_REQUISITION.CREATEDBY](../../../source/tables/adempiere.m_requisition.md) | `bronze."createdby"` |
| `UPDATED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_REQUISITION.UPDATED](../../../source/tables/adempiere.m_requisition.md) | `bronze."updated"` |
| `UPDATEDBY` | `bigint` |  | not_null | [ADEMPIERE.M_REQUISITION.UPDATEDBY](../../../source/tables/adempiere.m_requisition.md) | `bronze."updatedby"` |
| `DOCUMENTNO` | `varchar` |  | not_null | [ADEMPIERE.M_REQUISITION.DOCUMENTNO](../../../source/tables/adempiere.m_requisition.md) | `bronze."documentno"` |
| `DESCRIPTION` | `varchar` |  |  | [ADEMPIERE.M_REQUISITION.DESCRIPTION](../../../source/tables/adempiere.m_requisition.md) | `bronze."description"` |
| `HELP` | `varchar` |  |  | [ADEMPIERE.M_REQUISITION.HELP](../../../source/tables/adempiere.m_requisition.md) | `bronze."help"` |
| `AD_USER_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__AD_USER."AD_USER_ID" | [ADEMPIERE.M_REQUISITION.AD_USER_ID](../../../source/tables/adempiere.m_requisition.md) | `bronze."ad_user_id"` |
| `M_PRICELIST_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | [ADEMPIERE.M_REQUISITION.M_PRICELIST_ID](../../../source/tables/adempiere.m_requisition.md) | `bronze."m_pricelist_id"` |
| `M_WAREHOUSE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | [ADEMPIERE.M_REQUISITION.M_WAREHOUSE_ID](../../../source/tables/adempiere.m_requisition.md) | `bronze."m_warehouse_id"` |
| `ISAPPROVED` | `boolean` |  | not_null | [ADEMPIERE.M_REQUISITION.ISAPPROVED](../../../source/tables/adempiere.m_requisition.md) | `CASE bronze."isapproved" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PRIORITYRULE` | `varchar` |  | not_null, accepted_values ['1', '3', '5', '7', '9'] | [ADEMPIERE.M_REQUISITION.PRIORITYRULE](../../../source/tables/adempiere.m_requisition.md) | `bronze."priorityrule"` |
| `DATEREQUIRED` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_REQUISITION.DATEREQUIRED](../../../source/tables/adempiere.m_requisition.md) | `bronze."daterequired"` |
| `TOTALLINES` | `decimal(38,2)` |  | not_null | [ADEMPIERE.M_REQUISITION.TOTALLINES](../../../source/tables/adempiere.m_requisition.md) | `bronze."totallines"` |
| `DOCACTION` | `varchar` |  | not_null, accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | [ADEMPIERE.M_REQUISITION.DOCACTION](../../../source/tables/adempiere.m_requisition.md) | `bronze."docaction"` |
| `DOCSTATUS` | `varchar` |  | not_null, accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | [ADEMPIERE.M_REQUISITION.DOCSTATUS](../../../source/tables/adempiere.m_requisition.md) | `bronze."docstatus"` |
| `PROCESSING` | `boolean` |  |  | [ADEMPIERE.M_REQUISITION.PROCESSING](../../../source/tables/adempiere.m_requisition.md) | `CASE bronze."processing" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `PROCESSED` | `boolean` |  | not_null | [ADEMPIERE.M_REQUISITION.PROCESSED](../../../source/tables/adempiere.m_requisition.md) | `CASE bronze."processed" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `POSTED` | `boolean` |  | not_null | [ADEMPIERE.M_REQUISITION.POSTED](../../../source/tables/adempiere.m_requisition.md) | `CASE bronze."posted" WHEN 'Y' THEN TRUE WHEN 'N' THEN FALSE END` |
| `DATEDOC` | `timestamp(6)` |  | not_null | [ADEMPIERE.M_REQUISITION.DATEDOC](../../../source/tables/adempiere.m_requisition.md) | `bronze."datedoc"` |
| `C_DOCTYPE_ID` | `bigint` |  | not_null, relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | [ADEMPIERE.M_REQUISITION.C_DOCTYPE_ID](../../../source/tables/adempiere.m_requisition.md) | `bronze."c_doctype_id"` |
| `PROCESSEDON` | `decimal(38,0)` |  |  | [ADEMPIERE.M_REQUISITION.PROCESSEDON](../../../source/tables/adempiere.m_requisition.md) | `bronze."processedon"` |
| `M_REQUISITION_UU` | `varchar` |  |  | [ADEMPIERE.M_REQUISITION.M_REQUISITION_UU](../../../source/tables/adempiere.m_requisition.md) | `bronze."m_requisition_uu"` |

## Tests

| Column | Test | Rule | Evidence | Last result |
|---|---|---|---|---|
| `M_REQUISITION_ID` | unique | primary-key | the source's primary key | — |
| `M_REQUISITION_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_CLIENT_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_ORG_ID` | not_null | not-null | the source column is NOT NULL | — |
| `ISACTIVE` | not_null | not-null | the source column is NOT NULL | — |
| `CREATED` | not_null | not-null | the source column is NOT NULL | — |
| `CREATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATED` | not_null | not-null | the source column is NOT NULL | — |
| `UPDATEDBY` | not_null | not-null | the source column is NOT NULL | — |
| `DOCUMENTNO` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | not_null | not-null | the source column is NOT NULL | — |
| `AD_USER_ID` | relationships → ADEMPIERE__AD_USER."AD_USER_ID" | foreign-key | foreign key ADUSER_MREQUISITION | — |
| `M_PRICELIST_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_PRICELIST_ID` | relationships → ADEMPIERE__M_PRICELIST."M_PRICELIST_ID" | foreign-key | foreign key MPROCELIST_MREQUISITION | — |
| `M_WAREHOUSE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `M_WAREHOUSE_ID` | relationships → ADEMPIERE__M_WAREHOUSE."M_WAREHOUSE_ID" | foreign-key | foreign key MWAREHOUSE_MREQUISITION | — |
| `ISAPPROVED` | not_null | not-null | the source column is NOT NULL | — |
| `PRIORITYRULE` | not_null | not-null | the source column is NOT NULL | — |
| `PRIORITYRULE` | accepted_values ['1', '3', '5', '7', '9'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DATEREQUIRED` | not_null | not-null | the source column is NOT NULL | — |
| `TOTALLINES` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | not_null | not-null | the source column is NOT NULL | — |
| `DOCACTION` | accepted_values ['--', 'AP', 'CL', 'CO', 'IN', 'PO', 'PR', 'RA', 'RC', 'RE', 'RJ', 'VO', 'WC', 'XL'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `DOCSTATUS` | not_null | not-null | the source column is NOT NULL | — |
| `DOCSTATUS` | accepted_values ['??', 'AP', 'CL', 'CO', 'DR', 'IN', 'IP', 'NA', 'RE', 'VO', 'WC', 'WP'] | code-list | the application model's list (code-declared; the dictionary can add values) | — |
| `PROCESSED` | not_null | not-null | the source column is NOT NULL | — |
| `POSTED` | not_null | not-null | the source column is NOT NULL | — |
| `DATEDOC` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | not_null | not-null | the source column is NOT NULL | — |
| `C_DOCTYPE_ID` | relationships → ADEMPIERE__C_DOCTYPE."C_DOCTYPE_ID" | foreign-key | foreign key CDOCTYPE_MREQUISITION | — |

## SQL

```sql
-- Generated by ekos-lakehouse (RFC 0193). Do not edit: regenerate.
{{ config(materialized='table', schema='silver_ADEMPIERE', alias='M_REQUISITION') }}

with bronze as (
    select * from {{ source('bronze_idem_ADEMPIERE', 'M_REQUISITION') }}
)

select
    "M_REQUISITION_ID",
    "AD_CLIENT_ID",
    "AD_ORG_ID",
    case "ISACTIVE" when 'Y' then true when 'N' then false end as "ISACTIVE",
    "CREATED",
    "CREATEDBY",
    "UPDATED",
    "UPDATEDBY",
    "DOCUMENTNO",
    "DESCRIPTION",
    "HELP",
    "AD_USER_ID",
    "M_PRICELIST_ID",
    "M_WAREHOUSE_ID",
    case "ISAPPROVED" when 'Y' then true when 'N' then false end as "ISAPPROVED",
    "PRIORITYRULE",
    "DATEREQUIRED",
    "TOTALLINES",
    "DOCACTION",
    "DOCSTATUS",
    case "PROCESSING" when 'Y' then true when 'N' then false end as "PROCESSING",
    case "PROCESSED" when 'Y' then true when 'N' then false end as "PROCESSED",
    case "POSTED" when 'Y' then true when 'N' then false end as "POSTED",
    "DATEDOC",
    "C_DOCTYPE_ID",
    "PROCESSEDON",
    "M_REQUISITION_UU",
    "_ekos_loaded_at" as "_ekos_bronze_loaded_at"
from bronze
```
